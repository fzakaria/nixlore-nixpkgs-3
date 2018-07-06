From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost missing dependency on which
Date: Fri, 06 Jul 2018 09:58:17 +0000
Message-ID: <34263.c402988490@nixpkgs.nixlore.dev>
In-Reply-To: <34263@nixpkgs.nixlore.dev>
References: <34263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34263#issuecomment-402988490
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) As @Infinisil said, that isn't really an issue as it does not affect build results. The issue did not receive any attention for 5 months, so I'm closing.

If someone is willing to submit a patch to add `which` to `nativeBuildInputs` of `boost`, you're more than welcome.
