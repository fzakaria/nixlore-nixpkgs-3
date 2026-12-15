From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-volk: hardcode libvulkan path
Date: Tue, 15 Dec 2026 03:55:15 +0000
Message-ID: <599872.c7722820508@nixpkgs.nixlore.dev>
In-Reply-To: <599872@nixpkgs.nixlore.dev>
References: <599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599872#issuecomment-7722820508
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably check for other things that add libvulkan to rpath because of this? Also, maybe use a patch instead of `substituteInPlace`?
