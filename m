From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages mismatch
Date: Mon, 05 Mar 2018 22:52:46 +0000
Message-ID: <36318.c370596744@nixpkgs.nixlore.dev>
In-Reply-To: <36318@nixpkgs.nixlore.dev>
References: <36318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36318#issuecomment-370596744
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it depends on what this `x86_energy_perf_policy` package does, but if it's just an userspace tool (which it seems) it probably doesn't matter if the version doesn't match the running kernel. I guess it's coming from the `tlp` package, that could use the `linuxPackages_latest` version to have all the latest features available.
