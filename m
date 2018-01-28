From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/powerManagement: set `cpuFreqGovernor` with `mkOptionDefault`
Date: Sun, 28 Jan 2018 20:54:21 +0000
Message-ID: <34350.c361095059@nixpkgs.nixlore.dev>
In-Reply-To: <34350@nixpkgs.nixlore.dev>
References: <34350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34350#issuecomment-361095059
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I removed that definition after some more digging in 36103e9863cfabf660c07f7230fc5d2162f85b92. Not explicitly setting cpufreq governors by default should be fine.
