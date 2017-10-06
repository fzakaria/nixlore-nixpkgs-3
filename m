From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libQt5WebKit.so telescop even when in different user environments ?
Date: Fri, 06 Oct 2017 19:24:03 +0000
Message-ID: <30115.c334847538@nixpkgs.nixlore.dev>
In-Reply-To: <30115@nixpkgs.nixlore.dev>
References: <30115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30115#issuecomment-334847538
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense this isn't possible. You install packages that have the same paths in your profile. Collisions will occur. You would want to use e.g. `nix-shell -p devEnv`.
