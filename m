From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Sun, 20 Dec 2026 16:25:24 +0000
Message-ID: <602306.c7890253270@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-7890253270
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220162524.X_iKnlcJytaapzmV2soVmqMox_7zInShXP_4kBOQ6qo@z>

I'm still not sure about this. We'd be one of the first distros to remove the ed25519 host key. Most still have RSA, ECDSA (with whatever key size it was at creation), ed25519 and mldsa-ed25519
