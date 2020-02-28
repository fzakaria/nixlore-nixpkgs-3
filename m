From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix node updater
Date: Fri, 28 Feb 2020 12:12:31 +0000
Message-ID: <81275.c592487123@nixpkgs.nixlore.dev>
In-Reply-To: <81275@nixpkgs.nixlore.dev>
References: <81275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81275#issuecomment-592487123
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be related to the new temp directory used by `generate.sh`, `node2nix` use absolute paths if some of it's parameters are absolute paths.
