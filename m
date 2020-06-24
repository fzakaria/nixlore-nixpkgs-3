From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling for mingw doesn't find gcc DLLs
Date: Wed, 24 Jun 2020 05:41:14 +0000
Message-ID: <38451.c648602229@nixpkgs.nixlore.dev>
In-Reply-To: <38451@nixpkgs.nixlore.dev>
References: <38451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38451#issuecomment-648602229
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hello package seems to work, but it's still the case that DLLs are not forwarded. I'm trying to cross-compile something else, and no DLLs are showing up. Additionally, there isn't any `lib/` folder in any of the cross-compiled libraries' derivations. The DLLs they build are being put in the `bin/` folder, but not forwarded to any packages that depend on them.
