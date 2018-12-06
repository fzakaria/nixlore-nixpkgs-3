From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support generating DSA-like DH parameters
Date: Thu, 06 Dec 2018 11:13:00 +0000
Message-ID: <51617.c444836877@nixpkgs.nixlore.dev>
In-Reply-To: <51617@nixpkgs.nixlore.dev>
References: <51617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51617#issuecomment-444836877
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My situation is pretty much the same as the linked SE question: 4096 bit dhparam size, entropy is plentiful (tried with haveged as well), and quoting the answer again:
>If openssl uses a lot of CPU then it is not blocked waiting for "entropy". OpenSSL is actually sane in that respect, and uses a cryptographically secure PRNG to extend an initial seed into as many bits as it needs.
