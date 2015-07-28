From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: add a symlink for libGLESv2.so.2
Date: Tue, 28 Jul 2015 10:37:28 +0000
Message-ID: <9024.c125550226@nixpkgs.nixlore.dev>
In-Reply-To: <9024@nixpkgs.nixlore.dev>
References: <9024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9024#issuecomment-125550226
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, a good addition, I believe. I checked that Fedora has the symlink and there are no other such symlinks (except for `.1` and full-version ones). Our builder is rather hacky in this respect.
