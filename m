From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim/configurable.nix broken?
Date: Sat, 04 Mar 2017 00:09:52 +0000
Message-ID: <23448.c284105381@nixpkgs.nixlore.dev>
In-Reply-To: <23448@nixpkgs.nixlore.dev>
References: <23448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23448#issuecomment-284105381
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim_configurable uses `overridableDerivation`, perhaps that does not work properly with overrideAttrs?
