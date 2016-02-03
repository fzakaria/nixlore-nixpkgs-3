From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve checking for FHS paths in udev rules
Date: Wed, 03 Feb 2016 15:31:35 +0000
Message-ID: <12804.c179294413@nixpkgs.nixlore.dev>
In-Reply-To: <12804@nixpkgs.nixlore.dev>
References: <12804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12804#issuecomment-179294413
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need that `allowImpurePaths` option? Maybe we can just fail unconditionally?
