From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add setgid wrapper for postqueue/postdrop
Date: Mon, 15 Oct 2018 12:37:01 +0000
Message-ID: <48460.c429836576@nixpkgs.nixlore.dev>
In-Reply-To: <48460@nixpkgs.nixlore.dev>
References: <48460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48460#issuecomment-429836576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48460&attempt_id=0c4982ec-d05b-485c-a2d7-d37fce41f85e)

Attempted: postfix

Partial log (click to expand)
```
these paths will be fetched (2.61 MiB download, 18.98 MiB unpacked):
  /nix/store/i3w00macinabbk9f1sdk8vqlfzyssk4p-cyrus-sasl-2.1.26-dev
  /nix/store/pcsfvqyf44vqjpmpgip37mw0d5vsgqp6-postfix-3.3.1
  /nix/store/v5ivp0l5wvjq8l73g6r671plj45jxq1c-cyrus-sasl-2.1.26-bin
copying path '/nix/store/v5ivp0l5wvjq8l73g6r671plj45jxq1c-cyrus-sasl-2.1.26-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/i3w00macinabbk9f1sdk8vqlfzyssk4p-cyrus-sasl-2.1.26-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pcsfvqyf44vqjpmpgip37mw0d5vsgqp6-postfix-3.3.1' from 'https://cache.nixos.org'...
/nix/store/pcsfvqyf44vqjpmpgip37mw0d5vsgqp6-postfix-3.3.1
```
