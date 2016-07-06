From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Wed, 06 Jul 2016 15:44:16 +0000
Message-ID: <16754.c230813017@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-230813017
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd check that your /etc/nsswitch.conf has mymachines in it, and that nscd is running.
