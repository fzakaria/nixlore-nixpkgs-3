From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Mon, 20 Mar 2017 15:40:24 +0000
Message-ID: <23819.c287799267@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-287799267
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fontconfig-penultimate` is my own fork; it's `fontconfig-ultimate` without substitutions or font-specific rendering hacks. Rather than being configurable, it's supposed to provide a set of static defaults.

For the Changelog, I said,

>      Updated to FreeType 2.7.1, including a new TrueType engine.
>      The new engine replaces the Infinality engine which was the default in
>      NixOS. The default font rendering settings are now provided by
>      fontconfig-penultimate, replacing fontconfig-ultimate; the new defaults
>      are less invasive and provide rendering that is more consistent with
>      other systems and hopefully with each font designer's intent. Some
>      system-wide configuration has been removed from the Fontconfig NixOS
>      module where user Fontconfig settings are available.

Should I be more detailed? I thought for the Changelog, a high-level summary would be sufficient.
