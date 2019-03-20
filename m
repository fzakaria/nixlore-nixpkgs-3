From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia building failure for linux 5
Date: Wed, 20 Mar 2019 21:48:10 +0000
Message-ID: <57062.c475041739@nixpkgs.nixlore.dev>
In-Reply-To: <57062@nixpkgs.nixlore.dev>
References: <57062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57062#issuecomment-475041739
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where are you seeing the errors? While `vdpau` still works for hardware acceleration, I believe NVDEC is the recommended way by NVIDIA.
