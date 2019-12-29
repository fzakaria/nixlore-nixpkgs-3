From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenSC: 0.19.0 -> 0.20.0
Date: Sun, 29 Dec 2019 23:21:07 +0000
Message-ID: <76666.c569551248@nixpkgs.nixlore.dev>
In-Reply-To: <76666@nixpkgs.nixlore.dev>
References: <76666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76666#issuecomment-569551248
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! For this easy kind of backport you could just state it in the description of the PR, that it needs to be backported to `release-19.09`.

Also this closes https://github.com/NixOS/nixpkgs/issues/76013 due to the [release notes](https://github.com/OpenSC/OpenSC/releases/tag/0.20.0).
