From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs:Always import from /dev/disk/by-id
Date: Sun, 13 Dec 2015 21:49:30 +0000
Message-ID: <11668.c164301260@nixpkgs.nixlore.dev>
In-Reply-To: <11668@nixpkgs.nixlore.dev>
References: <11668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11668#issuecomment-164301260
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check out the release-15.09 branch and cherry-pick your commit onto it, and rebuild your system from that? If you want to be more sure of not doing from-source builds, you can cherry-pick onto the corresponding branch in https://github.com/NixOS/nixpkgs-channels
