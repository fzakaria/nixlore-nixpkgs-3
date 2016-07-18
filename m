From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: build failure
Date: Mon, 18 Jul 2016 22:55:33 +0000
Message-ID: <17089.c233483592@nixpkgs.nixlore.dev>
In-Reply-To: <17089@nixpkgs.nixlore.dev>
References: <17089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17089#issuecomment-233483592
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that the issue is caused by this line: https://github.com/NixOS/nixpkgs/commit/766ea7c4ca6dc54bd26a28f67a99257bde2ff331#diff-dc6630727addbd2bd1a622476955d26dR107. I've added `-p` and currently checking if that fixes the issue.

UPD: no luck
