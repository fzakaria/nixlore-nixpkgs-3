From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 20:15:54 +0000
Message-ID: <8800.c121368646@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121368646
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah, hmm, you're right. It doesn't work here either. Do tv-shows use a different codec or need a different libffmpegsumo.so?

The only error I see when playing is:

```
[3833:0714/221128:INFO:CONSOLE(53)] ""%c[%cERROR%c] subtitleProvider.fetch()" "color: black;" "color: red;" "color: black;" "Unable to extract subtitle"", source: app://host/src/app/app.js (53)
```

But it seems to me that's unrelated.

@sv244 Could you shed some light on this?
