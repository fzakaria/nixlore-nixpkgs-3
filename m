From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove patch revision from package version
Date: Thu, 28 Nov 2019 14:03:37 +0000
Message-ID: <74494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74494
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The version should not change when patches are applied. See https://github.com/NixOS/nixpkgs/issues/73228#issuecomment-552526517 for reference on the topic.

There are some packages that have some addition to the release version number for patches.

This issue is to clean up our metadata.

### Steps to reproduce

I have created a list of all versions containing `-` and `_`:

https://gist.github.com/davidak/54c8222e63b229a30574d6e0a1263125

But in many cases it seems to be the upstream version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74494
