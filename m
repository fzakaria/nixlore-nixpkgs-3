From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automysqlinit: init at 3.0_rc6
Date: Tue, 16 Apr 2019 01:58:01 +0000
Message-ID: <59381.c483481468@nixpkgs.nixlore.dev>
In-Reply-To: <59381@nixpkgs.nixlore.dev>
References: <59381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59381#issuecomment-483481468
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very nice module, actually even enjoyed reviewing this

I'm very glad to hear that. It was fun trying out a new backend (bash) for a `config` property that I've never considered before this.

I'll note I made one change in my latest push which wasn't part of your review. I added `mysql_dump_single_transaction = true;` to the default `config` which appears to be a better fit after some more real world testing. Of course users are free to change as they see fit.
