From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Wed, 13 May 2015 21:42:51 +0000
Message-ID: <7835.c101824895@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-101824895
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second patch add the `importsArgs` feature after all, to filter attributes which should not come from the module system evaluation, even if they are not present in the `extraArgs`.
