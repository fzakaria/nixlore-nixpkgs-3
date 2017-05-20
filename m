From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix typo in manual about options without defaults
Date: Sat, 20 May 2017 05:17:56 +0000
Message-ID: <25934.c302851668@nixpkgs.nixlore.dev>
In-Reply-To: <25934@nixpkgs.nixlore.dev>
References: <25934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25934#issuecomment-302851668
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only guess at the author's intentions here, but I read "used" as meaning "declared": failing to declare a value for an option that has no default results in eval failure.

With the proposed change, it reads more like you'll get an error if you refer to an option that has no default.
