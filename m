From: "ne0phyte" <ne0phyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-gcc-libc: binutils 2.25->2.26, gcc 4.8.4->5.3.0, avr-libc 1.8.1->2.0
Date: Thu, 31 Mar 2016 06:22:56 +0000
Message-ID: <14332.c203775494@nixpkgs.nixlore.dev>
In-Reply-To: <14332@nixpkgs.nixlore.dev>
References: <14332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14332#issuecomment-203775494
X-GitHub-Login: ne0phyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package build is hitting the 4mb travis log limit...
What's best practice in this case? Running make with ---silent?
