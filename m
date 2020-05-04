From: "tobinjones" <tobinjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: ulauncher paths finding
Date: Mon, 04 May 2020 03:43:46 +0000
Message-ID: <85350.c623243423@nixpkgs.nixlore.dev>
In-Reply-To: <85350@nixpkgs.nixlore.dev>
References: <85350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85350#issuecomment-623243423
X-GitHub-Login: tobinjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note that I have the same issue, running up-to-date NixOS. I note that I have no `ulauncher` directory in `/run/current-system/sw/`.

In the meantime I am using this patch as an overlay, which works.
