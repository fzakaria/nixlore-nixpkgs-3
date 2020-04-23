From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 13:52:56 +0000
Message-ID: <85861.c618406212@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618406212
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extraDomains` does have the issue at the moment that once you set it; it isn't updated anymore. https://github.com/NixOS/nixpkgs/issues/84633 (see last bullet point)

The fix for this I will probably try to get backported
