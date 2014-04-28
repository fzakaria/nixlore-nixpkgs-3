From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious failed mount units block other services from starting
Date: Mon, 28 Apr 2014 15:12:08 +0000
Message-ID: <2362.c41570156@nixpkgs.nixlore.dev>
In-Reply-To: <2362@nixpkgs.nixlore.dev>
References: <2362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2362#issuecomment-41570156
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, how can one make FS mount non-critical? I think we should make all non-critical by default except for `/` and `/boot`. (see #1858)
