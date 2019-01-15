From: "luigy" <luigy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: fix musl build
Date: Tue, 15 Jan 2019 15:21:23 +0000
Message-ID: <53364.c454430143@nixpkgs.nixlore.dev>
In-Reply-To: <53364@nixpkgs.nixlore.dev>
References: <53364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53364#issuecomment-454430143
X-GitHub-Login: luigy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/53809 was the same thing I ran into.  I ended up copying the derivation build from another store for the machine that hit this. The commit ac7f4c0 should also fix it for me, though the patch does not look necessary anymore but I have not verified it myself other than building it
