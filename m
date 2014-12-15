From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change default timezone to UTC.
Date: Mon, 15 Dec 2014 08:42:23 +0000
Message-ID: <5332.c66963518@nixpkgs.nixlore.dev>
In-Reply-To: <5332@nixpkgs.nixlore.dev>
References: <5332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5332#issuecomment-66963518
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timezone is a user-like setting, but the physical location of the machine is the same for all users, so it makes sense to configure it globally by the administrator (although it may make little sense for servers; I have no idea about that).

Note: `/usr/share/...` paths are hardly a thing to recommend on NixOS. I suspect the per-user configuration would currently have to be slightly more complicated.
