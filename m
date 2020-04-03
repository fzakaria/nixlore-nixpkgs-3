From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support removing python from zfs/grub closure
Date: Fri, 03 Apr 2020 13:45:44 +0000
Message-ID: <84129.c608442160@nixpkgs.nixlore.dev>
In-Reply-To: <84129@nixpkgs.nixlore.dev>
References: <84129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84129#issuecomment-608442160
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I'm using this on a system that gets deployed via DigitalOcean images (using https://github.com/NixOS/nixpkgs/pull/66978). The bigger the image, the longer it takes to upload (and possibly costs more and takes more time to load), so I'm trying to keep that to a minimum.
