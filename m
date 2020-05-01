From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: fix to find OpenGL libraries
Date: Fri, 01 May 2020 14:25:49 +0000
Message-ID: <86475.c622409387@nixpkgs.nixlore.dev>
In-Reply-To: <86475@nixpkgs.nixlore.dev>
References: <86475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86475#issuecomment-622409387
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg complains about `called without required argument 'mesa_drivers'`, does it means that ofborg does not have `mesa_drivers`? That's annoying, but `mesa_drivers` in this derivation was already a hack (see commit comment), so I'll try to find a better solution.
