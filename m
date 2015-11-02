From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup GlusterFS server cluster, create volumes and mount it on client
Date: Mon, 02 Nov 2015 07:08:30 +0000
Message-ID: <9877.c152938835@nixpkgs.nixlore.dev>
In-Reply-To: <9877@nixpkgs.nixlore.dev>
References: <9877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9877#issuecomment-152938835
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out. The available package in the repo works fine. I need to figure out as how to write NixOS module such that the gluster service is launched at the boot time.
