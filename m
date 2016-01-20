From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick 6.9.2-0 download missing
Date: Wed, 20 Jan 2016 07:39:02 +0000
Message-ID: <12493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12493
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download for 6.9.2-0 is missing from: ftp://ftp.imagemagick.org/pub/ImageMagick/releases/ It seems like they clear everything but the latest patch release from the download site.

Two options for bumping the version:
- 6.9.2-10
- 6.9.3-1

http://imagemagick.org/script/changelog.php

I suggest using 6.9.2 not 6.9.3 because it's unlikely to get a new patch release, meaning the download link will continue to work for a long time.

Cc maintainers: @the-kenny @wkennington

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12493
