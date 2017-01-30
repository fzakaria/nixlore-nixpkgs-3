From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 18:10:06 +0000
Message-ID: <22284.c276142470@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276142470
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar With the patch we maintain the ability to locate ICDs in `/sw/share`, which could be useful in cases where they aren't tied to the graphics hardware.

As for the `XDG_DATA_DIRS` vs `EXTRASYSCONFDIR`, I don't have really strong feelings either way.  It would be nice if `vulkan-loader` was still portable, but that shouldn't be a big deal.
