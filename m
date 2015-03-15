From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apparmor 2.9
Date: Sun, 15 Mar 2015 19:16:04 +0000
Message-ID: <6771.c81204459@nixpkgs.nixlore.dev>
In-Reply-To: <6771@nixpkgs.nixlore.dev>
References: <6771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6771#issuecomment-81204459
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. So, if you don't mind in the future, I kind of like the condensed version of the original `apparmor.nix` module (e.g. with the superfluous whitespace/comments removed and keeping it short). Aside from reading better (purely IMO), the other gain is it makes it much easier to see in the diff what actually changed when it hasn't been totally reformatted (OTOH I'm guilty of this sometimes).

Anyway, minor nitpicking that can be done in a cleanup if I ever bother (since the module doesn't actually have to do much anyway it's not a big deal...)
