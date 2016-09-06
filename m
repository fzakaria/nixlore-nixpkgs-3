From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd fails to start on 16.09: /var/emtpy must be owned by root and not group or world-writable
Date: Tue, 06 Sep 2016 13:54:47 +0000
Message-ID: <18358.c244957320@nixpkgs.nixlore.dev>
In-Reply-To: <18358@nixpkgs.nixlore.dev>
References: <18358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18358#issuecomment-244957320
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume some service changed `/var/empty`, since it's the default directory for users.

This machine has been upgraded for a few NixOS stable releases, so it must be that it was writable at one time or changed by root.
