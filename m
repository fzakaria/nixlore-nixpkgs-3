From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Sat, 29 Sep 2018 09:41:20 +0000
Message-ID: <47415.c425631875@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-425631875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That will probably work only if the OS is running on ~mesa~ the free drivers.  The point of libGL impurity is that the libGL implementation depends on the currently loaded in-kernel GPU code.
