From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: splitString, fix string comparison, use eqStrings instead
Date: Tue, 18 Feb 2014 09:43:30 +0000
Message-ID: <1774.c35367446@nixpkgs.nixlore.dev>
In-Reply-To: <1774@nixpkgs.nixlore.dev>
References: <1774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1774#issuecomment-35367446
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well i had a problem(debugging for hours) that `==` was not able to compare two strings and i still don't know why. That fixed it. Can you explain me what could have been the problem? Is there more types of strings in nix?
