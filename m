From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Wed, 03 Jun 2015 13:19:10 +0000
Message-ID: <8152.c108404822@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-108404822
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I've seen one CI system do it is to plot build stats for different build nodes in different colors. Sure, the system can't figure out automatically if something is high or not, but by grouping by the machine that built it (or some classifier of the type of machine), a human looking at the graph can get a much better sense for abnormalities.
