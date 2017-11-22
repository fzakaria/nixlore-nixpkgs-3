From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Munin: Fix broken plugins
Date: Wed, 22 Nov 2017 20:17:08 +0000
Message-ID: <31916.c346462250@nixpkgs.nixlore.dev>
In-Reply-To: <31916@nixpkgs.nixlore.dev>
References: <31916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31916#issuecomment-346462250
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the only thing strange in that diff is that the hddtemp_smartctl and meminfo plugins no longer work after applying this PR.
