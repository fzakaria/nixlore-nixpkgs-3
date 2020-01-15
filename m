From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nssTools seems to be the same package as nss
Date: Wed, 15 Jan 2020 05:06:04 +0000
Message-ID: <71267.c574498082@nixpkgs.nixlore.dev>
In-Reply-To: <71267@nixpkgs.nixlore.dev>
References: <71267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71267#issuecomment-574498082
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you should be closing this. If `nssTools` package is meant to supply `certutil` compared to `nss`, then the `nssTools` attribute should be updated to get the actual tools.
