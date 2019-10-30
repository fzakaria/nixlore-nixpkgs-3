From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iwd: 0.22 -> 1.0
Date: Wed, 30 Oct 2019 20:20:26 +0000
Message-ID: <72321.c548094918@nixpkgs.nixlore.dev>
In-Reply-To: <72321@nixpkgs.nixlore.dev>
References: <72321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72321#issuecomment-548094918
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also at some point I had to add this, I believe it's in the 1.0 release:

```
    "--with-systemd-networkdir=${placeholder "out"}/lib/systemd/system/"
```

And we may consider teaching NixOS to prefer a certain value for persistent naming when using iwd (they want it off).
