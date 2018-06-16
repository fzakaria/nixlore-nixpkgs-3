From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Sat, 16 Jun 2018 02:57:03 +0000
Message-ID: <39149.c397781689@nixpkgs.nixlore.dev>
In-Reply-To: <39149@nixpkgs.nixlore.dev>
References: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149#issuecomment-397781689
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @damienleone.  I think this is a NixOS-specific issue; I asked someone on a different distro to check `vulkaninfo` after having upgraded to driver version 390.67, and it showed a non-zero number of available formats.  I guess something about NixOS is making libxcb-glx.so.0 unavailable to the driver.
