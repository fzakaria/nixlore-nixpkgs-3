From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pycuda: bump cudatoolkit dependency, fix boost, fix build
Date: Sun, 17 May 2020 20:20:00 +0000
Message-ID: <88031.rc426300689@nixpkgs.nixlore.dev>
In-Reply-To: <88031.rc426297980@nixpkgs.nixlore.dev>
References: <88031@nixpkgs.nixlore.dev> <88031.rc426297980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88031#discussion_r426300689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
> @@ -2,7 +2,6 @@
>  , fetchPypi
>  , fetchFromGitHub
>  , Mako
> -, boost

Actually there code look right on the first glance:

```
>>> "boost_python-py%d%d" % sys.version_info[:2]
'boost_python-py37'
```
