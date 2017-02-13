From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.argparse was blocking 16.09 channel update
Date: Mon, 13 Feb 2017 10:01:55 +0000
Message-ID: <22697.c279342249@nixpkgs.nixlore.dev>
In-Reply-To: <22697@nixpkgs.nixlore.dev>
References: <22697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22697#issuecomment-279342249
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ENOSYS` is a really strange code for a transient error.  I'm used to errors pointing to resource exhaustion, such as fork being denied, out-of-space, etc.
