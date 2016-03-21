From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Squid, Remove Old Versions for CVE-2016-2571
Date: Mon, 21 Mar 2016 14:14:11 +0000
Message-ID: <14087.c199303266@nixpkgs.nixlore.dev>
In-Reply-To: <14087@nixpkgs.nixlore.dev>
References: <14087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14087#issuecomment-199303266
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this is failing to build, but it seems someone broke chrome, so nox-rebuild is failing:

```
error: while querying the derivation named ‘google-chrome-49.0.2623.87’:
while evaluating the attribute ‘src’ of the derivation ‘google-chrome-49.0.2623.87’ at /home/grahamc/.nox/nixpkgs/pkgs/applications/networking/browsers/google-chrome/default.nix:60:3:
anonymous function at /home/grahamc/.nox/nixpkgs/pkgs/build-support/fetchurl/default.nix:44:1 called with unexpected argument ‘type’, at /home/grahamc/.nox/nixpkgs/pkgs/applications/networking/browsers/google-chrome/default.nix:62:9
```
