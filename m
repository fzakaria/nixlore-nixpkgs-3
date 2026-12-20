From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Sun, 20 Dec 2026 21:57:36 +0000
Message-ID: <602306.c7895339426@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-7895339426
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220215736.eJc61-I5_hdgyzNDqfoXJYfkqUBgcFIhmUQqXXH6ViU@z>

> I'm still not sure about this. We'd be one of the first distros to remove the ed25519 host key. Most still have RSA, ECDSA (with whatever key size it was at creation), ed25519 and mldsa-ed25519

Can you expand on this, please?
My way of thinking was that clients tend to have newer software than servers when it comes to SSH (think of crappy appliances and whatnot), so connecting to such systems is IMHO not much of an issue. And we're not making it impossible to do so, but altering a default that I'd thus expect to be fine for most people.
