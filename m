From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: Fix startup
Date: Thu, 05 Dec 2019 18:13:54 +0000
Message-ID: <74852.c562248785@nixpkgs.nixlore.dev>
In-Reply-To: <74852@nixpkgs.nixlore.dev>
References: <74852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74852#issuecomment-562248785
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @srhb how should the "hopefully" be understood?

As in I don't know whether something is subtly broken or just changed without documentation still, but I have not found anything yet. The test passed simply by fixing up the systemd unit, but the rest of the changes I made after noticing that my real setup was still broken, eg. with nginx being unable to talk to the socket. :)

If you have a better method to verify things, I'm all ears.
