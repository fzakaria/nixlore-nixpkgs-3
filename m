From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: temp fix for font size on Retina displays
Date: Mon, 17 Jul 2017 20:13:17 +0000
Message-ID: <27392.c315869085@nixpkgs.nixlore.dev>
In-Reply-To: <27392@nixpkgs.nixlore.dev>
References: <27392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27392#issuecomment-315869085
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this patch does have some positive effect on current master. E.g., in `gnumeric`, without this patch, the fonts are clearly rendered too big. They look correctly sized with this patch.
