From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.fontconfig.defaultFonts.emoji` does not work for some fonts
Date: Thu, 06 Aug 2020 20:29:46 +0000
Message-ID: <86713.c670176468@nixpkgs.nixlore.dev>
In-Reply-To: <86713@nixpkgs.nixlore.dev>
References: <86713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86713#issuecomment-670176468
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've noted that it's with penultimate fontconfig where this option doesn't work, which we were aware of and why penultimate is no longer the default.

Has `fonts.fontconfig.defaultFonts.emoji` been fixed without penultimate fontconfig, since this issue was made? When I made this issue, `fonts.fontconfig.defaultFonts.emoji` did not work, even without penultimate fontconfig. See my original description of this bug.
