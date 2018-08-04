From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Sat, 04 Aug 2018 05:34:33 +0000
Message-ID: <39149.c410425347@nixpkgs.nixlore.dev>
In-Reply-To: <39149@nixpkgs.nixlore.dev>
References: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149#issuecomment-410425347
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An ugly but working workaround is putting libxcb to LD_LIBRARY_PATH.
