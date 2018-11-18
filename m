From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: allow configuring PHP package per-pool
Date: Sun, 18 Nov 2018 16:21:58 +0000
Message-ID: <41440.c439705027@nixpkgs.nixlore.dev>
In-Reply-To: <41440@nixpkgs.nixlore.dev>
References: <41440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41440#issuecomment-439705027
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Reading the history is confusing… @wmertens, what is the state of this? I somehow get the feeling that it's ready except it has no test for `phpfpm` yet. And actually, there *is* a test for phpfpm: `nextcloud` uses it.

So, let's try:

@GrahamcOfBorg test nextcloud
