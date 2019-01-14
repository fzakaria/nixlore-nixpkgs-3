From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create compilation database for C/C++ packages
Date: Mon, 14 Jan 2019 12:48:11 +0000
Message-ID: <53832.c453993501@nixpkgs.nixlore.dev>
In-Reply-To: <53832@nixpkgs.nixlore.dev>
References: <53832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53832#issuecomment-453993501
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how helpful this would be since software is built in the sandbox and the source ends up being in `/build`, where it won't be found after the fact.
