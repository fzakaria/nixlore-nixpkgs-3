From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xorg: batch of updates, bump luit
Date: Sun, 17 Mar 2019 10:48:07 +0000
Message-ID: <57778.c473654041@nixpkgs.nixlore.dev>
In-Reply-To: <57778@nixpkgs.nixlore.dev>
References: <57778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57778#issuecomment-473654041
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libXdmcp` contains security fix, although the issue itself has been known (with patch to fix) for some time.. but I don't think we were doing so.

See: https://lists.x.org/archives/xorg-announce/2019-March/002974.html
