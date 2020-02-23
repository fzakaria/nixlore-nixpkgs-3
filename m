From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Radeon RX 5700XT "(EE) No devices detected"
Date: Sun, 23 Feb 2020 12:25:41 +0000
Message-ID: <80815.c590063326@nixpkgs.nixlore.dev>
In-Reply-To: <80815@nixpkgs.nixlore.dev>
References: <80815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80815#issuecomment-590063326
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing jumping out at me is the X server amdgpu module saying "no devices detected" even though lspci is reporting that the GPU is being used by the kernel amdgpu driver. So the kernel detects the GPU but the X server doesn't?
