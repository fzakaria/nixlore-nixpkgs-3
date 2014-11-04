From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgraded termite to v8, and its dependency vte to v0.38.0
Date: Tue, 04 Nov 2014 18:21:14 +0000
Message-ID: <4237.c61688231@nixpkgs.nixlore.dev>
In-Reply-To: <4237@nixpkgs.nixlore.dev>
References: <4237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4237#issuecomment-61688231
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make version as `version=NUMBER` because otherwise nix's system of version changing detection fails. I mean pkg name should be smth like `termite-8`.
