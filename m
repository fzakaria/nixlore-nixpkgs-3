From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: separate key generation into another service
Date: Thu, 20 Oct 2016 16:02:50 +0000
Message-ID: <19635.c255150028@nixpkgs.nixlore.dev>
In-Reply-To: <19635@nixpkgs.nixlore.dev>
References: <19635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19635#issuecomment-255150028
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 If I remember correctly, any client that supports ECDSA also supports ED25519 (ED25519 is normally preferred over ECDSA) and any client that supports DSA also supports RSA (RSA is normally preferred over DSA).

So then there is no point to generating ECDSA or DSA host keys.
