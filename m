From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: broken build
Date: Fri, 06 Jul 2018 12:40:59 +0000
Message-ID: <37619.c403022418@nixpkgs.nixlore.dev>
In-Reply-To: <37619@nixpkgs.nixlore.dev>
References: <37619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37619#issuecomment-403022418
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`getentropy` seems to be a relatively (sigh) recent system call on 
Linux, what is the kernel version on the builder? Locally from master
(as of some random point between 06:00 and 10:00 UTC) I can build both
versions.
