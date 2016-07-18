From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.1.6 -> 1.1.12
Date: Mon, 18 Jul 2016 09:13:14 +0000
Message-ID: <16956.c233280559@nixpkgs.nixlore.dev>
In-Reply-To: <16956@nixpkgs.nixlore.dev>
References: <16956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16956#issuecomment-233280559
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually replace fetchurl when appropriate, surprised I didn't here.

Regarding the hash changes, I think Github fixed the issue on their end. Also fetchFromGitHub ends-up accessing that same URL anyways so unless it has some cleanup builtin I don't think it makes much difference. The main benefit to fetchFromGitHub in my view is that it lets us select mirrors or fix the url in case github changes their mind.
