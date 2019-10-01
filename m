From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 01 Oct 2019 23:17:19 +0000
Message-ID: <68809.c537270319@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-537270319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe

4080270cb69bfc62903b5f3fb3eb9ccbe5251ae8 (linux 5.3)
a4340caa4d307f5c27c25d5b60b72378cb345eed (zfs 0.8.2)
987d4fe0717efd398ab88b96735cd3cbb24bffbc (llvm 9)

can be reverted now since master has these versions.
