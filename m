From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Mon, 01 May 2017 11:12:32 +0000
Message-ID: <25311.c298319834@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-298319834
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I added the dependency in `display-manager` pretty recently, to fix an X server startup failure: e6bcff4d53ed3d2b4c65bb55368d69c6488530d2. So the issue in that commit would have to be addressed first.
