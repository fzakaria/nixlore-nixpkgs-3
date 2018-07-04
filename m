From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The tarball job doesn't fit memory anymore
Date: Wed, 04 Jul 2018 13:41:30 +0000
Message-ID: <43015.c402482809@nixpkgs.nixlore.dev>
In-Reply-To: <43015@nixpkgs.nixlore.dev>
References: <43015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43015#issuecomment-402482809
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the first failing commit is 0b36a94ed4 (it fails and parent doesn't), but from the top of my head the change doesn't seem significantly expensive.  Still, /cc @peti.
