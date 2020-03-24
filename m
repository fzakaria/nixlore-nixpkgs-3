From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Tue, 24 Mar 2020 09:45:48 +0000
Message-ID: <83241.c603136073@nixpkgs.nixlore.dev>
In-Reply-To: <83241@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#issuecomment-603136073
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some test improvements:
 - test the allowed characters by invoking `derivation`
 - test a string that is too long
 - test a string that is too long by itself, but not after bad chars are filtered out
