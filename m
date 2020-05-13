From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.1.1
Date: Wed, 13 May 2020 19:20:26 +0000
Message-ID: <86694.r411194964@nixpkgs.nixlore.dev>
In-Reply-To: <86694@nixpkgs.nixlore.dev>
References: <86694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86694#pullrequestreview-411194964
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for addressing these! A couple more formatting nitpicks, but other than that this looks good to go to me.

The build failed on 64-bit ARM due to freeimage's vendored libpng; I tried to fix it but got lost in the weeds. It's already tracked in #77653, so I opened #86694 to mark freeimage as broken on AArch64 for now.
