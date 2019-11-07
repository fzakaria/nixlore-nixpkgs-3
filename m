From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: snapshot-157 -> snapshot-161
Date: Thu, 07 Nov 2019 18:34:31 +0000
Message-ID: <71380.c551207167@nixpkgs.nixlore.dev>
In-Reply-To: <71380@nixpkgs.nixlore.dev>
References: <71380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71380#issuecomment-551207167
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. Do you mind adding `hydraPlatforms = [];` in meta in the meantime?
It would save some Hydra resources for other pkgs.
