From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.6 -> 1.1.8
Date: Fri, 08 Dec 2017 20:19:18 +0000
Message-ID: <32462.r82263401@nixpkgs.nixlore.dev>
In-Reply-To: <32462@nixpkgs.nixlore.dev>
References: <32462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32462#pullrequestreview-82263401
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`preBuild` fails on Darwin because `src/drivers/fluid_coreaudio.c` does not exist.
