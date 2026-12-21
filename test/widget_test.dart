import 'package:flutter_test/flutter_test.dart';
import 'package:github_explorer/models/repository.dart';

void main() {
  test('missing metadata has readable defaults', () {
    final repo = Repository.fromJson({'language': null, 'description': null});
    expect(repo.language, 'Unknown');
    expect(repo.description, 'No description provided');
    expect(repo.stargazersCount, 0);
  });

  test('the repository link and star count survive parsing', () {
    const url = 'https://github.com/RehanAhmadDev/github_explorer';
    final repo = Repository.fromJson({'html_url': url, 'stargazers_count': 7});
    expect(repo.htmlUrl, url);
    expect(repo.stargazersCount, 7);
  });
}
