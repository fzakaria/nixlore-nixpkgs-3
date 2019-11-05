From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Tue, 05 Nov 2019 18:11:21 +0000
Message-ID: <66601.c549948105@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-549948105
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That should be correct according to the docs

Might make sense to only put Nvidia first if you do actually have render offloading enabled. Doesn't sound like a big deal because you don't typically hot swap render offloading.

Would make sense to report this to the NVidia docs site though
