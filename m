From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epkowa doesn't recognize x770 USB scanner
Date: Sun, 07 Jun 2020 14:28:11 +0000
Message-ID: <88732.c640227147@nixpkgs.nixlore.dev>
In-Reply-To: <88732@nixpkgs.nixlore.dev>
References: <88732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88732#issuecomment-640227147
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. That does seem to fix it. I had already noticed the existence of that patch, but didn't realize that 20.03 didn't have it in. When I run `scanimage` from today's `nixos-unstable-small` it recognizes my scanner.

Is there any chance of having this backported to 20.03?
