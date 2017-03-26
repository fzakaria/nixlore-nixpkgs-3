From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix #21745, preserve container connectivity when the bridge changes
Date: Sun, 26 Mar 2017 16:41:44 +0000
Message-ID: <22850.c289296241@nixpkgs.nixlore.dev>
In-Reply-To: <22850@nixpkgs.nixlore.dev>
References: <22850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22850#issuecomment-289296241
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, once you have one bridge with stp enabled, changing the stp state on the other interfaces should not be a problem anymore. Because then the rstp daemon is already running and all is well.
