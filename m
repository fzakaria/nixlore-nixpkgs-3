From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Sat, 25 Mar 2017 21:24:15 +0000
Message-ID: <11886.c289240461@nixpkgs.nixlore.dev>
In-Reply-To: <11886@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#issuecomment-289240461
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tomasz Czyż <notifications@github.com> writes:

> I was also wondering if the name should be changed to yubico (from u2f). Yubico has pam module named u2f but it looks like yubikey is supported but I'm not sure if that is universal or not. If it's universal, it's kine of unfortunate that default key files are named yubikey. What do you think?

It is universal, I have a trezor which works with pam-u2f.
