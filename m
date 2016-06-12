From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation without an "out" output not possible
Date: Sun, 12 Jun 2016 19:48:20 +0000
Message-ID: <16182.c225456472@nixpkgs.nixlore.dev>
In-Reply-To: <16182@nixpkgs.nixlore.dev>
References: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182#issuecomment-225456472
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many output targets have "$out" as the default. If you don't provide that and don't provide an explicit override for them, you'll get this unfortunately unhelpful message.
