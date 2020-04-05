From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 4.0.12 -> 4.2.5
Date: Sun, 05 Apr 2020 08:50:13 +0000
Message-ID: <84320.r387795311@nixpkgs.nixlore.dev>
In-Reply-To: <84320@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320#pullrequestreview-387795311
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why two Python 3 scons versions? I don't think we should do that. Have only one. I also suggest splitting the whole scons change into a separate PR.
