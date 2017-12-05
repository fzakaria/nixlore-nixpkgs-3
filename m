From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm service: init
Date: Tue, 05 Dec 2017 13:48:47 +0000
Message-ID: <32261.c349308969@nixpkgs.nixlore.dev>
In-Reply-To: <32261@nixpkgs.nixlore.dev>
References: <32261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32261#issuecomment-349308969
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the changes requested by @joachifm. Also I noticed, that I forgot to use the option `extraConfig` in the start script.

These changes are tested on my server (if rebased to 17.09).
