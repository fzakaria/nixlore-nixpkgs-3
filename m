From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impure GNU specific sed usage
Date: Sat, 24 Nov 2018 01:05:43 +0000
Message-ID: <50952.c441334659@nixpkgs.nixlore.dev>
In-Reply-To: <50952@nixpkgs.nixlore.dev>
References: <50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50952#issuecomment-441334659
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sed should be an alias for gnused. I think the only times you have to worry about non-GNU tools is:

- In the unpack-bootstrap-tools.sh script
- Bootstrapping when using the native stdenv
