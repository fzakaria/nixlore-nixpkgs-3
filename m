From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brightness control broken in kde plasma on master
Date: Wed, 16 Oct 2019 17:53:09 +0000
Message-ID: <71102.c542818105@nixpkgs.nixlore.dev>
In-Reply-To: <71102@nixpkgs.nixlore.dev>
References: <71102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71102#issuecomment-542818105
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I recently added myself to the `video` group so that I could use `acpilight` on the command line to work around this issue.  It did not fix this issue for me though.

(Note: `acpilight`'s version of the `xbacklight` command worked for me, while `xorg.xbacklight`'s `xbacklight` did not.)
