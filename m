From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Mon, 14 Sep 2015 20:32:54 +0000
Message-ID: <9848.c140197694@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140197694
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to mount it by root and it will be accessible to users via these options. (That is what I do).
