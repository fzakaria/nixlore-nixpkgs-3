From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithHoogle broken
Date: Sat, 03 Sep 2016 16:07:35 +0000
Message-ID: <17540.c244554933@nixpkgs.nixlore.dev>
In-Reply-To: <17540@nixpkgs.nixlore.dev>
References: <17540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17540#issuecomment-244554933
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please bind directly to hoogle_4_2_43 without creating an intermediate hoogle4 attribute.
