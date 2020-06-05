From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNAT Invalid command line option, can't compile Ada code
Date: Fri, 05 Jun 2020 09:29:07 +0000
Message-ID: <30533.c639367103@nixpkgs.nixlore.dev>
In-Reply-To: <30533@nixpkgs.nixlore.dev>
References: <30533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30533#issuecomment-639367103
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our default gnat is in version 9 now, so these errors shouldn't happen.  To be sure, `gnatmake hello.adb` works for me.
