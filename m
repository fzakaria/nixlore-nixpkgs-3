From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: update to 227
Date: Fri, 30 Oct 2015 15:16:13 +0000
Message-ID: <6671.c152552779@nixpkgs.nixlore.dev>
In-Reply-To: <6671@nixpkgs.nixlore.dev>
References: <6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6671#issuecomment-152552779
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still some failing builds: http://hydra.nixos.org/jobset/nixos/systemd-227

The build failures have been mostly due to libgudev becoming a separate package.
