From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modularity: Document the ability to use non-files in imports
Date: Wed, 28 Nov 2018 13:46:21 +0000
Message-ID: <50503.c442451856@nixpkgs.nixlore.dev>
In-Reply-To: <50503@nixpkgs.nixlore.dev>
References: <50503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50503#issuecomment-442451856
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a slippery slope, you'll soon regret saving those 5s once you're deep debugging some coercion gone wrong, without having the line number where it happened.

I think we should at very least make this clear (in red) in the documentation.
