From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix search paths in suid processes
Date: Sun, 19 Feb 2017 22:22:33 +0000
Message-ID: <23003.c280954555@nixpkgs.nixlore.dev>
In-Reply-To: <23003@nixpkgs.nixlore.dev>
References: <23003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23003#issuecomment-280954555
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was under the impression that you don't remove `SYSCONFDIR` and `EXTRASYSCONFDIR` -- I don't see anything hinting at this in this patch, and [current code](https://github.com/KhronosGroup/Vulkan-LoaderAndValidationLayers/blob/master/loader/loader.c#L2668) looks fine too. Or have I been misreading something yet again? D:
