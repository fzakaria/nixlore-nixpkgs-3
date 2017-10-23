From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zorba glib-2.0 not found
Date: Mon, 23 Oct 2017 18:46:38 +0000
Message-ID: <30683.c338758594@nixpkgs.nixlore.dev>
In-Reply-To: <30683@nixpkgs.nixlore.dev>
References: <30683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30683#issuecomment-338758594
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this things separately so far
- added `glib.dev` to  `nativebuildInputs`
- added path for `glib.dev` in `preConfigue` to the `PATH`
- added path  `glib.dev/pkgconfig` to the `PATH`

I still get the same error
