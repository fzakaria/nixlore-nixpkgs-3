From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.8 retains runtime reference on the python that built it
Date: Wed, 17 Aug 2016 20:24:00 +0000
Message-ID: <17789.c240536003@nixpkgs.nixlore.dev>
In-Reply-To: <17789@nixpkgs.nixlore.dev>
References: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789#issuecomment-240536003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are any of those even useful at all? They could go into a separate output, or they could be purged depending on an option set during bootstrapping...
