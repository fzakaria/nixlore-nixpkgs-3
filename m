From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Fri, 16 Jun 2017 00:10:52 +0000
Message-ID: <26275.c308898177@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-308898177
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you'll want these

```
$ ./print-hashes.sh 2017-04-27 1.17.0
39d16ce0f618ba37ee1024b83e4822a2d38e6ba9f341ff2020d34df94c7a6beb  rust-1.17.0-i686-unknown-linux-gnu.tar.gz
bbb0e249a7a3e8143b569706c7d2e7e5f51932c753b7fd26c58ccd2015b02c6b  rust-1.17.0-x86_64-unknown-linux-gnu.tar.gz
308132b33d4002f95a725c2d31b975ff37905e3644894ed86e614b03ded70265  rust-1.17.0-i686-apple-darwin.tar.gz
1689060c07ec727e9756f19c9373045668471ab56fd8f53e92701150bbe2032b  rust-1.17.0-x86_64-apple-darwin.tar.gz

```
