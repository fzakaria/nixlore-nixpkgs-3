From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Sat, 10 Jun 2017 06:09:23 +0000
Message-ID: <19154.c307545554@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-307545554
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment I can't burn a cd. Brasero doesn't list my write device and can only write images to my hard drive, and k3b has the same issue as OP. I don't know how to do it otherwise. I'm in the cdrom group.

I also tried to chown /dev/cdrom to my user without sucess. (I changed it back to root:cdrom).
