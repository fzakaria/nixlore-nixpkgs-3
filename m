From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The package amdgpu-pro is packaged for any kernel version even though kernel version is fixed
Date: Sat, 02 Apr 2022 21:01:57 +0000
Message-ID: <79562.c1086723343@nixpkgs.nixlore.dev>
In-Reply-To: <79562@nixpkgs.nixlore.dev>
References: <79562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79562#issuecomment-1086723343
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure of the best way to fix this, as it's not clear which kernel versions the dkms module will actually work with.  amdgpu-pro has at least been updated since this issue was created.
