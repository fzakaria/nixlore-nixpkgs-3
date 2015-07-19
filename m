From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Sun, 19 Jul 2015 16:09:38 +0000
Message-ID: <8844.c122676469@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-122676469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That Qt5 thing is really strange. I bisected it: I can reproduce the error on d253b3d875d and not on the parent commit (I tried several times), but the only difference is a coreutils test! Note that on the parent I did succeed multiple times, but I was getting different hashes of the output.
