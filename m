From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fido2: 0.7.3 -> 0.8.1
Date: Mon, 02 Dec 2019 15:56:39 +0000
Message-ID: <74816.c560457393@nixpkgs.nixlore.dev>
In-Reply-To: <74816@nixpkgs.nixlore.dev>
References: <74816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74816#issuecomment-560457393
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak Well, there is an alternative of reverting a8d207c605e4eeb37869c835f75fa5401e9e30fa that would fix all of the packages. Unfortunately, there doesn't seem to be a way to prevent automated fido2 bump from landing on master again, so I'm leaning towards merging this as well.
