From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Sun, 06 Dec 2015 16:44:12 +0000
Message-ID: <10726.c162327995@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-162327995
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is [KUP](https://sslab.gtisc.gatech.edu/pages/kup.html); it uses CRIU/kexec and in general seems to be the most flexible approach.

I found some code at https://github.com/sanidhya/kup-linux/tree/kup-ppp; cc @sanidhya who perhaps can explain KUP's status.
