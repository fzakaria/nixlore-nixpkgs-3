From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Mon, 04 Apr 2016 22:02:00 +0000
Message-ID: <14454.c205516279@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205516279
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but see the comment by @vcunat on #11915 that using patchelf would be cleaner. But I don't know these things very well, so I am not sure what else to say :)
