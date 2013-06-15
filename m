From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kerberos in openssh
Date: Sat, 15 Jun 2013 17:02:32 +0000
Message-ID: <627.c19499709@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627#issuecomment-19499709
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks,

I am getting better and simplifying my patch. Still a question:

Choosing my openssh in .nixpkgs/config.nix works, user your code above.

However, I have $NIXPKGS_CONFIG pointing to /etc/nix/nixpkgs-config.nix (the default), with the same lines
and this fails (I just created the file, may be I need to reboot) ?

Another question, shall I make the package name depend upon kerberos installation or not ?

Thanks for your help,
Christophe
