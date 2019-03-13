From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: don't use grep -q, as it causes Broken pipe
Date: Wed, 13 Mar 2019 06:51:21 +0000
Message-ID: <56958.c472301689@nixpkgs.nixlore.dev>
In-Reply-To: <56958@nixpkgs.nixlore.dev>
References: <56958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56958#issuecomment-472301689
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It requires rebuilding Qt, so I'll leave this for staging job.

Since when does this need to rebuild Qt? Looking at the changed paths reported by ofborg, I can't see anything related to that, am I blind?
