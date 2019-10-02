From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: add missing setuptools dependency
Date: Wed, 02 Oct 2019 11:09:52 +0000
Message-ID: <70241.c537445157@nixpkgs.nixlore.dev>
In-Reply-To: <70241@nixpkgs.nixlore.dev>
References: <70241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70241#issuecomment-537445157
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ vulnix
Traceback (most recent call last):
  File "/nix/store/380y6sbvk9a8f868s5m9hgx7hyfw629w-vulnix-1.8.2/bin/.vulnix-wrapped", line 7, in <module>
    from vulnix.main import main
  File "/nix/store/380y6sbvk9a8f868s5m9hgx7hyfw629w-vulnix-1.8.2/lib/python3.7/site-packages/vulnix/main.py", line 29, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
