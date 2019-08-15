From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update PyPy and FOSS EDA tools
Date: Thu, 15 Aug 2019 17:00:25 +0000
Message-ID: <66596.c521716681@nixpkgs.nixlore.dev>
In-Reply-To: <66596@nixpkgs.nixlore.dev>
References: <66596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66596#issuecomment-521716681
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to know. The aarch64 failure is anomalous, but it looks like x86_64 tried to build pypy 7.1.1 from source since it's not using the prebuilt expression. This causes the build to timeout since pypy takes A Long Time. I suppose what we actually want to do is perhaps split the PyPy update into its own PR, maybe.

I'll test this on my own machine later today.
