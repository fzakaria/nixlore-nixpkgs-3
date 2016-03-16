From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add option to skip flags for native optimizations
Date: Wed, 16 Mar 2016 05:06:57 +0000
Message-ID: <13941.c197155441@nixpkgs.nixlore.dev>
In-Reply-To: <13941@nixpkgs.nixlore.dev>
References: <13941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13941#issuecomment-197155441
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the `-march=` was there to override a hard-coded `-march=native`, but I checked the git log and it seems you're right. Never mind.

(So... I apparently had to remove several `"-march=native"`s... _from nixpkgs itself_? What the...)
