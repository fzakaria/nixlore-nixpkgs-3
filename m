From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Fri, 24 Feb 2017 18:39:40 +0000
Message-ID: <23122.c282369489@nixpkgs.nixlore.dev>
In-Reply-To: <23122@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#issuecomment-282369489
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test failure looks like it's something timezone related, setting `export TZ=UTC` in preCheck might fix it.
