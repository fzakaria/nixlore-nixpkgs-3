From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile: locale.Error: unsupported locale setting
Date: Tue, 19 Jun 2018 08:03:21 +0000
Message-ID: <41784.c398311260@nixpkgs.nixlore.dev>
In-Reply-To: <41784@nixpkgs.nixlore.dev>
References: <41784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41784#issuecomment-398311260
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading #38991 (especially, [this comment](https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-382132960)) I uninstalled khard from my user environment and added it to my `environment.systemPackages` which solved the issue for me.
