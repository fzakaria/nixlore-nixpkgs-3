From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] enlightenment.efl: 1.23.3 -> 1.24.0; new test module
Date: Sun, 03 May 2020 19:06:24 +0000
Message-ID: <86519.rc419145507@nixpkgs.nixlore.dev>
In-Reply-To: <86519.patch.c8e228f174e8@nixpkgs.nixlore.dev>
References: <86519@nixpkgs.nixlore.dev> <86519.patch.c8e228f174e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86519#discussion_r419145507
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
> @@ -18,12 +24,16 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ python.pkgs.dbus-python ];

```suggestion
  propagatedBuildInputs = [ dbus-python ];
```
