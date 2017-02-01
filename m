From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Wed, 01 Feb 2017 22:37:47 +0000
Message-ID: <21875.c276805993@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-276805993
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I have realized only now that type merging of `coercedTo` seems impossible anyway because we can't "merge" `coerceFunc` (unless we can solve halting problems :D). Thanks for explanation of this code! I'll make `typeMerge` return `null` always and write some tests.
