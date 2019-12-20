From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Fri, 20 Dec 2019 11:00:42 +0000
Message-ID: <75897.c567886040@nixpkgs.nixlore.dev>
In-Reply-To: <75897@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#issuecomment-567886040
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kjuvi It seems you've changed the package version to the rev of my patches. Can you return to https://github.com/stsdc/monitor/releases/tag/0.6.1, and just `fetchpatch` https://github.com/stsdc/monitor/commit/07d1984175fcaef2909029a387f830efd647471b.patch and https://github.com/stsdc/monitor/commit/ab2cfed150cd2a6b5c3fcee5297a65c1b429c674.patch. We should be using a released version.

Woops, you're right, I'll revert this...
