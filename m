From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: Add fedoraproject mirror.
Date: Mon, 09 Jan 2017 08:39:02 +0000
Message-ID: <21752.c271232355@nixpkgs.nixlore.dev>
In-Reply-To: <21752@nixpkgs.nixlore.dev>
References: <21752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21752#issuecomment-271232355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer: the new attribute `file_md5` passed to `mkDerivation` is (of course) passed as environment variable to the builder, which is an unpredictable change in principle and requires a rebuild.
