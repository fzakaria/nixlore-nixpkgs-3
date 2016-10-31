From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 12:59:18 +0000
Message-ID: <20016.c257287351@nixpkgs.nixlore.dev>
In-Reply-To: <20016@nixpkgs.nixlore.dev>
References: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257287351
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only fix I can provide for this right now is to revert the breaking changes: https://github.com/holidaycheck/nixpkgs/commit/a24fac3ee18fbfc0a00886c462551e7c05fad547

Makes me wonder if we could add a proper test for this.
