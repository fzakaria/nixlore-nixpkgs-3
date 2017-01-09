From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GIMP on Darwin (use Quartz)
Date: Mon, 09 Jan 2017 22:43:50 +0000
Message-ID: <20658.c271431839@nixpkgs.nixlore.dev>
In-Reply-To: <20658@nixpkgs.nixlore.dev>
References: <20658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20658#issuecomment-271431839
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This and your other PRs need `ApplicationServices` and I'm not sure what else breaks because of https://github.com/NixOS/nixpkgs/commit/0f67005c4a2651ab0d9a48468a4873cff3551b8b.
