From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd fails to start on 16.09: /var/emtpy must be owned by root and not group or world-writable
Date: Tue, 06 Sep 2016 13:56:23 +0000
Message-ID: <18358.c244957834@nixpkgs.nixlore.dev>
In-Reply-To: <18358@nixpkgs.nixlore.dev>
References: <18358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18358#issuecomment-244957834
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think making `/var/empty` immutable sounds correct, since this will pop up again.
