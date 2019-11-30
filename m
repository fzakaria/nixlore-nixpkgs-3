From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2 fails to build
Date: Sat, 30 Nov 2019 20:12:11 +0000
Message-ID: <74132.c560017172@nixpkgs.nixlore.dev>
In-Reply-To: <74132@nixpkgs.nixlore.dev>
References: <74132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74132#issuecomment-560017172
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading through some issue threads it looks like there are a number of problems with modern (versions `7` through `9`) `gcc` and `pcsx2` on the `1.4.0` release. It looks like a bit of a nightmare that I'm personally not interested in digging into...

I took a quick pass and came up with [this](https://github.com/NixOS/nixpkgs/compare/master...aanderse:pcsx2?expand=1) as a solution to make `pcsx2` build again. With this change the program builds & runs, but the `gtk` UI looks like garbage and I'm not convinced game controllers work.

@ilikeavocadoes are you interested in digging a bit deeper?
