From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitstatus: init at 20190506
Date: Wed, 29 May 2019 14:39:32 +0000
Message-ID: <61116.c496965673@nixpkgs.nixlore.dev>
In-Reply-To: <61116@nixpkgs.nixlore.dev>
References: <61116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61116#issuecomment-496965673
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build on darwin. Could you please either fix the build for darwin or restrict the supported platforms (see `meta.platforms` in the nixpkgs manual).
