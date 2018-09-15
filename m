From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk: update to 10.13
Date: Sat, 15 Sep 2018 21:20:29 +0000
Message-ID: <46699.c421636692@nixpkgs.nixlore.dev>
In-Reply-To: <46699@nixpkgs.nixlore.dev>
References: <46699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46699#issuecomment-421636692
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I introduced `CoreFoundation` in the frameworks as a hacky workaround for builds that fail with our old CF, I'm pretty sure nothing will need it anymore after the update.
