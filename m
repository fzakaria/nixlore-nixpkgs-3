From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] font-manager: 0.7.3.1 -> 0.7.4.1
Date: Sat, 19 Jan 2019 17:25:54 +0000
Message-ID: <54272.c455798725@nixpkgs.nixlore.dev>
In-Reply-To: <54272@nixpkgs.nixlore.dev>
References: <54272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54272#issuecomment-455798725
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I've never used meson before.

I've tried using meson, but I've got some errors/warnings:
```
lib/unicode/meson.build:23: WARNING: Passed invalid keyword argument "copy".
WARNING: This will become a hard error in the future.
lib/unicode/meson.build:23:0: ERROR:  Configure_file must have either "configuration" or "command".
```
```
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.
```
