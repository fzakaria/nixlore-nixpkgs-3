From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: allow use of ports < 1024
Date: Mon, 19 Jun 2017 10:32:58 +0000
Message-ID: <26632.c309402112@nixpkgs.nixlore.dev>
In-Reply-To: <26632@nixpkgs.nixlore.dev>
References: <26632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26632#issuecomment-309402112
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, the `RuntimeDirectory` is of course created.  I've updated the PR to use ambient capabilities as you suggest, and tested to confirm that port binding succeeeds.  I only just read up on the linux capability saga, so let me know if there's anything else I need to do here.
