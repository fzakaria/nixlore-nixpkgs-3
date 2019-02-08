From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo crontab -e doesn't work.
Date: Fri, 08 Feb 2019 16:42:07 +0000
Message-ID: <54827.c461865543@nixpkgs.nixlore.dev>
In-Reply-To: <54827@nixpkgs.nixlore.dev>
References: <54827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54827#issuecomment-461865543
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue. Current work around is `sudo EDITOR=vi/nano/whatever crontab -e` but this needs to be fixed.

See https://github.com/NixOS/nixpkgs/issues/7730#issuecomment-384589262
