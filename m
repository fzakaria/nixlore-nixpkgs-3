From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 20:55:12 +0000
Message-ID: <47610.c426059640@nixpkgs.nixlore.dev>
In-Reply-To: <47610@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#issuecomment-426059640
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau Updated. lib does have a `withFeatureAs`, but these "--with-" flags are truly optional and don't have "--without-" counterparts, so I made a `withOptional` function.
