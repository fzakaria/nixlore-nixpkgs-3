From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-dedupe: add new package at the latest git revision.
Date: Sat, 18 Feb 2017 17:07:00 +0000
Message-ID: <22938.c280859064@nixpkgs.nixlore.dev>
In-Reply-To: <22938@nixpkgs.nixlore.dev>
References: <22938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22938#issuecomment-280859064
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm it's not really WIP - it's marked with `meta.broken-true;` in the commit, so anyone testing it has to be aware of it. except of not being able to test it's primary function (lacking a workstation with vm's and throwaway data) it should work, it prints its help mesage just fine.
i think it probably needs these labels:
- 6.`topic: rust`
- 8.`has: package (new)`
- 9.`needs: community feedback` (or rather a new one: `needs: testing`)
