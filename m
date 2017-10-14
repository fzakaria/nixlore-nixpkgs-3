From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS question: How is NIXOS_EXTRA_MODULE_PATH meant to work?
Date: Sat, 14 Oct 2017 22:43:47 +0000
Message-ID: <30376.c336672482@nixpkgs.nixlore.dev>
In-Reply-To: <30376@nixpkgs.nixlore.dev>
References: <30376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30376#issuecomment-336672482
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with a `default.nix` being:
```nix
{ imports = import ./module-list.nix; }
```
