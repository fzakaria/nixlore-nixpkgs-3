From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Thu, 29 Oct 2026 19:14:12 +0000
Message-ID: <580618.c6506043755@nixpkgs.nixlore.dev>
In-Reply-To: <580618@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#issuecomment-6506043755
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029191412.ujkAo39e512x1MBMeHq--tQwz1qt9NQDn7zYhcsqkaA@z>

For me, this currently does not build, but if you apply this patch [1] then at least the package test I wrote for #456491 passes. I will have a deeper look tomorrow.

[1] [fix-build.patch](https://github.com/user-attachments/files/34150336/fix-build.patch)
