From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde_applications: 17.12.3 -> 18.04.0
Date: Sun, 22 Apr 2018 05:01:04 +0000
Message-ID: <39257.c383355669@nixpkgs.nixlore.dev>
In-Reply-To: <39257@nixpkgs.nixlore.dev>
References: <39257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39257#issuecomment-383355669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39257&attempt_id=1ae309f7-80af-4f7d-999c-44aa24a60c59)

Attempted: okteta

Partial log (click to expand)
```
shrinking /nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta/lib/libkasten3controllers.so.0.3.0
shrinking /nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta/lib/libkasten3core.so.0.3.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta/lib  /nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta/bin
patching script interpreter paths in /nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta
/nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3y1yc0imkd5q07q7g39pa8jdsr24snqd-okteta...
postPatchMkspecs
postPatchMkspecs
```
