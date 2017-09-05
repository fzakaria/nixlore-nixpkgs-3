From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: 77 -> 85
Date: Tue, 05 Sep 2017 00:55:35 +0000
Message-ID: <28785.c327045018@nixpkgs.nixlore.dev>
In-Reply-To: <28785@nixpkgs.nixlore.dev>
References: <28785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28785#issuecomment-327045018
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running diffoscope for a long time and was sad there was no progress reporting...
but apparently there is!

After some wrangling the python dependencies, ended up with this: https://github.com/dtzWill/nixpkgs/tree/feature/diffoscope-progressbar

Which also bumps to 86 which among other things adds support for `progressbar2`.

If this sounds good, feel free to grab the relevant commits or ping me and I'll do a PR in a day or two.
