From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyld: Symbol not found: ___CFObjCIsCollectable
Date: Thu, 27 Sep 2018 19:01:03 +0000
Message-ID: <45042.c425206481@nixpkgs.nixlore.dev>
In-Reply-To: <45042@nixpkgs.nixlore.dev>
References: <45042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45042#issuecomment-425206481
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should try using the impure Security framework for now. I looked at the issue and it's definitely not obvious what to do. Perhaps updating to the latest Apple open source release fixes it but just as likely could be something else.

/cc @copumpkin @pikajude
