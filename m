From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 1.20.6 -> 1.20.7
Date: Sun, 26 Jan 2020 18:10:38 +0000
Message-ID: <77706.c578527753@nixpkgs.nixlore.dev>
In-Reply-To: <77706@nixpkgs.nixlore.dev>
References: <77706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77706#issuecomment-578527753
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we might be practically affected by stuff like
> modesetting: Use EGL_MESA_query_driver to select DRI driver if possible

but it seems to work fine atop master (Intel notebook).  Pushed to master as 7ece448.
