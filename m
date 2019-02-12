From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlt: 6.10.0 -> 6.12.0
Date: Tue, 12 Feb 2019 13:33:58 +0000
Message-ID: <51370.c462760629@nixpkgs.nixlore.dev>
In-Reply-To: <51370@nixpkgs.nixlore.dev>
References: <51370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51370#issuecomment-462760629
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The configure flag `--enable-gpl` is repeated twice?

That's how you enable gpl x2 => gplv2 code, right?! :rofl:

Cleaning up, thank you for review and apologies for missing these things!
Oh hooray: in my defense the configureArgs were already dup'd haha.
Okay I'll check they don't somehow actually help xD.
