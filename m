From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix CUPS socket path to be default /var/run/cups/cups.sock
Date: Fri, 23 Feb 2018 16:05:38 +0000
Message-ID: <35390.c368053263@nixpkgs.nixlore.dev>
In-Reply-To: <35390@nixpkgs.nixlore.dev>
References: <35390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35390#issuecomment-368053263
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

17.09 actually doesn't require this PR -- it's a regression, `git blame` shows e5715d94645a4.
