From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Wed, 23 Nov 2016 18:01:05 +0000
Message-ID: <20631.c262588477@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-262588477
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor understood. This is just the officially recommended fix for CUDA 8 compatibility from the OpenCV community, as stated here: https://github.com/opencv/opencv/issues/6677 . I concur that there really *SHOULD* be an update to the main branch (e.g. 3.1.1, etc.); however, this seems unlikely due to the release cycle OpenCV has historically displayed.

I can try to open an issue/request for an update to the main branch, but I can't guarantee anything. This goes against my principles as well, but there isn't really anything we can do about this ASAP.
