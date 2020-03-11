From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Wed, 11 Mar 2020 10:16:22 +0000
Message-ID: <82102.c597549976@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-597549976
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I have it in my own custom module. You won't know the name of the container ahead of time. It would be a leaky abstraction.
