From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot log in with GDM display manager to a (GNOME 3 session in a) new user account
Date: Sat, 04 Feb 2017 14:47:07 +0000
Message-ID: <19164.c277450436@nixpkgs.nixlore.dev>
In-Reply-To: <19164@nixpkgs.nixlore.dev>
References: <19164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19164#issuecomment-277450436
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this again with

* NixOS: `16.09.1623.74f24c7`
* Nix version: `1.11.6`
* Nixpkgs version: `16.09.1623.74f24c7`

This time there were no "Oh no!" screen, just a black screen with mouse pointer.

Switching from `gdm` to `lightdm` also allowed to log in without issues.

---

*Update.*

Reproduced with

* NixOS: `17.03.1203.58e227052d`
* Nix version: `1.11.8`
* Nixpkgs version: `17.03.1203.58e227052d`
