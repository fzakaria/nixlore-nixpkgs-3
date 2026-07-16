From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.11.2 -> 2.14.1
Date: Thu, 16 Jul 2026 14:19:35 +0000
Message-ID: <537092.r4714650052@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092#pullrequestreview-4714650052
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260716141935.Ljk-vil5XYb_O0IACkf4uVnp6XpI8psFaPS0cmHEhRc@z>

Approved.

For the moment I can confirm that CP2K still builds with you changes and passes tests.  Psi4 still ships its custom version of Libint at the moment, so for now I would say we can live with that failure. I'm happy with the changes and happy to see libint build system got cleaned up upstream and here.

Reviewed-by: sheepforce <sheepforce@users.noreply.github.com>
