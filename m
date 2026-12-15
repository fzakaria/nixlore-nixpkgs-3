From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLauncher: networking is completely broken
Date: Tue, 15 Dec 2026 04:39:07 +0000
Message-ID: <536972.c7723717771@nixpkgs.nixlore.dev>
In-Reply-To: <536972@nixpkgs.nixlore.dev>
References: <536972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536972#issuecomment-7723717771
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a PR upstream to make the jar reproducible and it was merged, so now our jar matches the official one and hashes are identical.

The release including that fix is here in case anyone following this want to give it a try: https://github.com/NixOS/nixpkgs/pull/595266
