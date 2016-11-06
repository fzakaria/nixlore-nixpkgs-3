From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 06 Nov 2016 22:21:58 +0000
Message-ID: <19936.c258715661@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-258715661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there's a good reason why it isn't pinned to the booted system?

It doesn't seem intentional (used to be on X start until 852c270035f). In some cases it seems safe to switch `/run/opengl-driver{,32}` but I'd prefer to only do it on reboot, at least until we have a more reliable heuristics when it's safe to do. I hope I can find time soon to fix this.
