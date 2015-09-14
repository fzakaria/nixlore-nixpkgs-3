From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 3.7
Date: Mon, 14 Sep 2015 09:49:27 +0000
Message-ID: <9815.c140020618@nixpkgs.nixlore.dev>
In-Reply-To: <9815@nixpkgs.nixlore.dev>
References: <9815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9815#issuecomment-140020618
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for mesa, the latest stable release (10.6.7) can't yet deal with 3.7 renaming R600 to AMDGPU. It's likely 11.0.1 will be fine with that; I expect that release in about two weeks.
