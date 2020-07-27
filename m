From: "fatpat" <fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 - Chromium crashes with `Received signal 7 BUS_ADRERR 7fb0212cf000` and something about fonts
Date: Mon, 27 Jul 2020 07:16:45 +0000
Message-ID: <86703.c664166019@nixpkgs.nixlore.dev>
In-Reply-To: <86703@nixpkgs.nixlore.dev>
References: <86703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86703#issuecomment-664166019
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the fira fonts are causing this, what's the fix?

I have no clue, I have a similar problem and removing somes fonts (including fira-code) fixed the issue. I'm still trying to figure out ... I think it could be related to fontconfig update to 2.13 in my case
