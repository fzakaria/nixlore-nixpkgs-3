From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Print Test Page" in GNOME results in error
Date: Fri, 26 Aug 2016 17:04:16 +0000
Message-ID: <17990.c242792337@nixpkgs.nixlore.dev>
In-Reply-To: <17990@nixpkgs.nixlore.dev>
References: <17990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17990#issuecomment-242792337
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: Ah, there it is! I was looking in the wrong places (cups), found some false positives. I'll make a patch.
