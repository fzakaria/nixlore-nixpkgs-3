From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stable channel on top of release-XX.XX branches
Date: Wed, 03 May 2017 14:04:01 +0000
Message-ID: <25479.c298920510@nixpkgs.nixlore.dev>
In-Reply-To: <25479@nixpkgs.nixlore.dev>
References: <25479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25479#issuecomment-298920510
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why have a separate `macOS-XX.XX` "channel" if it'll always be the same hash as the NixOS release? The way I think about channels is that they're like branches/refs in Git: a mutable pointer into an immutable graph. It sounds like you're saying that we'll have two pointers that always point to the same `nixexprs.tar.xz`. Is it just about having non-confusing naming?
