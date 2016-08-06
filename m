From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa's vdpau is broken
Date: Sat, 06 Aug 2016 20:27:36 +0000
Message-ID: <17559.c238047154@nixpkgs.nixlore.dev>
In-Reply-To: <17559@nixpkgs.nixlore.dev>
References: <17559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17559#issuecomment-238047154
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it looks like it's all supposed to be symlinked to that single library but our way of moving to a different output broke the links.
