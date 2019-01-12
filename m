From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: Wait for shell for twice as long (10m)
Date: Sat, 12 Jan 2019 15:54:18 +0000
Message-ID: <53828.c453758107@nixpkgs.nixlore.dev>
In-Reply-To: <53828@nixpkgs.nixlore.dev>
References: <53828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53828#issuecomment-453758107
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually something else maybe to note for the underlying issue: `release-18.09-small` appears unhindered by this issue. Sure it doesn't have the installer tests, but `release-18.09` also failed with this error on non-installer tests, like https://hydra.nixos.org/build/86991955 , https://hydra.nixos.org/build/86932614 or https://hydra.nixos.org/build/86748255 .
