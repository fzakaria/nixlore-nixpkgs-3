From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 16 Jun 2016 23:46:07 +0000
Message-ID: <16017.c226645347@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-226645347
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started with an assumption that there's no need to have `goPackages` that aren't used in a compiled program.

IMO this is a pretty bad assumption. Removing `goPackages` has broken my local packages that used Go libraries, and it removed the `gore` and `go-ethereum` packages which produced executables.
