From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: change default keyserver to non-SKS
Date: Sun, 30 Jun 2019 19:21:13 +0000
Message-ID: <63952.c507060414@nixpkgs.nixlore.dev>
In-Reply-To: <63952@nixpkgs.nixlore.dev>
References: <63952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63952#issuecomment-507060414
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hi!  as one of the folks whose OpenPGP certificate has been affected by this flooding attack, as the author of [draft-dkg-openpgp-abuse-resistant-keystore](https://tools.ietf.org/html/draft-dkg-openpgp-abuse-resistant-keystore) which describes the attack, and as one of the debian developers responsible for co-maintaining both GnuPG and SKS, i'm definitely interested in this sort of change.

Thanks very much for reviewing. It's great to get input from somebody
with so much upstream knowledge.

> I'm not convinced that the nice simple change you've done is correct, though. :/  What sort of tests have you run?

I note from the rest of your comment that you saw that it did in fact
appear to work, but just to be clear, I tested a --recv-keys and a
--refresh-keys.
