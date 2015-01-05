From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Mon, 05 Jan 2015 18:41:39 +0000
Message-ID: <5515.c68754076@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515#issuecomment-68754076
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but I'm confused about the appearance of `config.services.openssh.hostKeys`, why do you need to download host keys from the cloud when you know what they are in the nixos config?
