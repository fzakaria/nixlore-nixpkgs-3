From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update jupyter and enable a few tests
Date: Wed, 25 Oct 2017 09:26:40 +0000
Message-ID: <30762.rc146799633@nixpkgs.nixlore.dev>
In-Reply-To: <30762.rc146783192@nixpkgs.nixlore.dev>
References: <30762@nixpkgs.nixlore.dev> <30762.rc146783192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30762#discussion_r146799633
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -21,32 +22,39 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1cea3bbbd03c8e5842a1403347a8cc8134486b3ce081a2e5b1952a00ea66ed54";
> +    sha256 = "1sh3jkkmjzv17c3r8ii3kfhpxi6dkjk846b2lfy71g9qwqdcvbvz";
>    };
>  
> -  LC_ALL = "en_US.UTF-8";
> +  LC_ALL = "en_US.utf8";

```
$ locale -a    
C
en_GB.utf8
en_US.utf8
POSIX
```
