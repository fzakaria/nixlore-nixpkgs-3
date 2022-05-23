From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Mon, 23 May 2022 13:09:51 +0000
Message-ID: <38552.c1134658913@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-1134658913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because C++ does not have a stable ABI (contrary to C), so you can't freely mix different compiler versions (or even vendors).
