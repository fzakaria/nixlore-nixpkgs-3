From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm-kcm: init at 5.10.5
Date: Thu, 12 Oct 2017 21:29:26 +0000
Message-ID: <30354.c336277421@nixpkgs.nixlore.dev>
In-Reply-To: <30354@nixpkgs.nixlore.dev>
References: <30354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30354#issuecomment-336277421
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its not implemented in such a way that it detects its read-only and just greys out all options?

This is KDE.
"Why would you check for a condition that is _obviously_ true?"

No sense in throwing it away. SDDM is terribly difficult to debug. Anything that makes that easier is good in my book.
