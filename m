From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.20.5 -> 0.21.0
Date: Sat, 25 Feb 2017 00:58:23 +0000
Message-ID: <23079.c282445379@nixpkgs.nixlore.dev>
In-Reply-To: <23079@nixpkgs.nixlore.dev>
References: <23079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23079#issuecomment-282445379
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR updated to rebase against NixOS/master.
@LnL7 Looks like your build failure is caused by insufficient memory, since crystal need ~5GB memory to build(at least for me), could you try again and see if it is caused by insufficient memory? thank you!
