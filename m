From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailutils: 2.2 -> 3.2
Date: Sun, 23 Jul 2017 20:46:15 +0000
Message-ID: <27595.c317280836@nixpkgs.nixlore.dev>
In-Reply-To: <27595@nixpkgs.nixlore.dev>
References: <27595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27595#issuecomment-317280836
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests fail on my system:

```
  2: MDA mode
 FAILED (mda.at:20)
  3: MDA mode, explicit envelope
 FAILED (mda.at:38)
  4: LMTP mode
 FAILED (lmtp.at:23)
  5: URL mode
 ok
  6: forwarding support
 ok
```

Do they require dns resolving perhaps?
