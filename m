From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Revert #75031 - caused 2 hydra failures
Date: Fri, 03 Jan 2020 14:04:38 +0000
Message-ID: <76881.c570580661@nixpkgs.nixlore.dev>
In-Reply-To: <76881@nixpkgs.nixlore.dev>
References: <76881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76881#issuecomment-570580661
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra eval was fixed by an earlier revert. Tarball would be fixed by this PR according to ofborg although it still fails for me.
