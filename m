From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jpegexiforient: init at 2002-02-17
Date: Wed, 13 Nov 2019 19:48:39 +0000
Message-ID: <73361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73361
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This allows `feh --edit` to work properly, whereas previously it would give
```
feh WARNING: lossless rotate: Failed to exec jpegexiforient: No such file or directory
feh WARNING: lossless rotate: Failed to update EXIF orientation tag: jpegexiforient returned 1
```

###### Things done

- [x] Built and tested on linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73361
base-commit: f224751a1a6858f11333e87b348d6bc10c633c3c
