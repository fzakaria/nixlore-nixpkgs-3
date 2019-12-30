From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Mon, 30 Dec 2019 17:13:42 +0000
Message-ID: <74927.r337152101@nixpkgs.nixlore.dev>
In-Reply-To: <74927@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#pullrequestreview-337152101
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module currently breaks with the following error:

```
error: anonymous function at /home/ma27/Projects/nixpkgs/pkgs/tools/security/bitwarden_rs/default.nix:1:1 called with unexpected argument 'dbBackend', at /home/ma27/Projects/nixpkgs/lib/customisation.nix:69:16
(use '--show-trace' to show detailed location information)
```
