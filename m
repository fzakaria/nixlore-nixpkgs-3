From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium won't start under hardened profile
Date: Sun, 11 Jun 2017 21:07:42 +0000
Message-ID: <26511.c307656913@nixpkgs.nixlore.dev>
In-Reply-To: <26511@nixpkgs.nixlore.dev>
References: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511#issuecomment-307656913
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd bet on the suid sandbox (or something like it) staying around for a while.  I believe Debian disables unprivileged userns by default (via kernel patch) while Arch Linux disables them outright. My impression is that the NixOS kernel is somewhat unusual in supporting _unprivileged_ userns creation out-of-the-box.
