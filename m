From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difference between weechat and weechat-unwrapped is unclear
Date: Tue, 02 Jul 2019 17:38:32 +0000
Message-ID: <64158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64158
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs offers two packages for Weechat: weechat (a.k.a. weechat-bin-env) and weechat-unwrapped (a.k.a. weechat). These packages seem to have identical `description` and `longDescription` fields, so it’s not clear what the difference is between them. How should I decide which one to install? When would I want to install one or the other? Weechat also has [its own section in the Nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-weechat) but the difference is not mentioned there either.

If someone wants to explain the difference to me in this issue thread, I’d be more than happy to open a PR that adds that information to the `longDescription` fields of the two packages 🙂


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-151-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(bdesham): `"nixpkgs-19.09pre184398.d98a165de78"`
 - nixpkgs: `/home/bdesham/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64158
