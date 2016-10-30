From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 30 Oct 2016 16:03:02 +0000
Message-ID: <19936.c257159888@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-257159888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/run/booted-system/...` would be a closer shot, I expect. I currently don't see a significant advantage for either (`/run/opengl-driver` vs. `/run/booted-system`), but honestly I don't even know what ICDs are for, so I don't seem a good judge for that.
