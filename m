From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install any package: unexpected $undefined error
Date: Wed, 27 Jun 2018 15:14:19 +0000
Message-ID: <42642.c400711079@nixpkgs.nixlore.dev>
In-Reply-To: <42642@nixpkgs.nixlore.dev>
References: <42642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42642#issuecomment-400711079
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised by this, but even so it seems likely to be fixed by updating your version of Nix!

Nixpkgs releases and current nix version on the corresponding channel:

| Nixpkgs release | Nix Version |
|---|---|
| 17.09 | 1.11.16 |
| 17.03 | 1.11.14 |
| 16.09 | 1.11.8 |
| 16.03 | 1.11.4 |

1.11.2 is truly ancient! :innocent:

Nix 2.0 has had a few growing pains but even moving to latest 1.11 would jump you ahead a few years of development!
