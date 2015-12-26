From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbDir: fix evaluation bug in xkbDir option
Date: Sat, 26 Dec 2015 07:37:11 +0000
Message-ID: <11951.c167292502@nixpkgs.nixlore.dev>
In-Reply-To: <11951@nixpkgs.nixlore.dev>
References: <11951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11951#issuecomment-167292502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect just using `type = types.package;` should be enough to make this work.
