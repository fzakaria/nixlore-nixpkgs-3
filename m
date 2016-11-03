From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Thu, 03 Nov 2016 15:51:37 +0000
Message-ID: <18825.c258184163@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-258184163
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much thanks! This is now more like ssh.

So, with this patch the example from https://github.com/NixOS/nixpkgs/pull/18825#discussion_r79999650 won't work, but you still can wrap it into `' '` by hand.

Don't know, which version community wants more, but I like your patch more.
