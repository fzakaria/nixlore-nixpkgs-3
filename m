From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: master: python-rlp build failure
Date: Thu, 02 Aug 2018 23:10:14 +0000
Message-ID: <44373.c410095770@nixpkgs.nixlore.dev>
In-Reply-To: <44373@nixpkgs.nixlore.dev>
References: <44373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44373#issuecomment-410095770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #44224.
No, we shouldn't revert again but package the new dependencies. The bump would happen again during the next batch upgrade.
