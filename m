From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgbobrus: init at 2017-08-29
Date: Fri, 01 Sep 2017 11:38:27 +0000
Message-ID: <28819.c326558987@nixpkgs.nixlore.dev>
In-Reply-To: <28819@nixpkgs.nixlore.dev>
References: <28819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28819#issuecomment-326558987
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see my problem: The commandline binary "svgbob_cli" is actually a subdir of the repository. And there is also the Cargo.lock file.

How to specify a subdir as the actual target?
