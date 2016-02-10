From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinc: enable chroot
Date: Wed, 10 Feb 2016 09:12:56 +0000
Message-ID: <12913.c182267588@nixpkgs.nixlore.dev>
In-Reply-To: <12913@nixpkgs.nixlore.dev>
References: <12913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12913#issuecomment-182267588
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be possibly better to add an option to disable chroot, if any scripts require it (which can be added through environment.etc)

+1. I would very much like an option to disable the chroot to ensure compatibility with existing setups (so setting chroot to false is enough to keep an existing setup working)
