From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papra: 26.7.1 -> 26.8.0
Date: Sun, 20 Dec 2026 11:41:36 +0000
Message-ID: <604601.r6429966769@nixpkgs.nixlore.dev>
In-Reply-To: <604601@nixpkgs.nixlore.dev>
References: <604601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604601#pullrequestreview-6429966769
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220114136.JAYEziTxt5POeDihtiv35QoOLAdjMEmRB6BXtHNZaoc@z>

Approved.

Confirmed working using the `tsx` patch from https://github.com/NixOS/nixpkgs/pull/604914

Since the issue with `tsx` is unrelated to this PR and Papra in `master` already broken I think we can kick off the bot to merge this PR and everything will be fixed once the `tsx` patch lands.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: wariuccio <wariuccio@users.noreply.github.com>
