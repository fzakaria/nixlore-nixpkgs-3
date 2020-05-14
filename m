From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] firefox: Add patch to fix AES GCM IV bit size
Date: Thu, 14 May 2020 00:16:41 +0000
Message-ID: <87773.c628312374@nixpkgs.nixlore.dev>
In-Reply-To: <87773@nixpkgs.nixlore.dev>
References: <87773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87773#issuecomment-628312374
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, makes sense. (I figured it wasn't a pinned dependency since in that case it seems like it might make more sense to pin to the version Firefox is expecting to avoid the patch, but I don't know enough about the details here to really comment.)
