From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Tue, 24 Mar 2020 00:44:03 +0000
Message-ID: <83241.c602937086@nixpkgs.nixlore.dev>
In-Reply-To: <83241@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#issuecomment-602937086
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the name to the suggested one and added some tests. Ideally the tests would generate random strings, put them through the function, then try to create a derivation with it. But our test infrastructure isn't really set up for that (yet?). So for now there's just a bunch of hardcoded ones.
