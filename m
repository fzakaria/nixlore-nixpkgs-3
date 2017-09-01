From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to turn of stripping globally
Date: Fri, 01 Sep 2017 12:43:05 +0000
Message-ID: <22799.c326570339@nixpkgs.nixlore.dev>
In-Reply-To: <22799@nixpkgs.nixlore.dev>
References: <22799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22799#issuecomment-326570339
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best to have a stdenv that applies the `dontStrip` to mkDerivation? What's the latest way to do stdenv adapters?
