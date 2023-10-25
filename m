From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container private networking not working when hardened profile is enabled
Date: Wed, 25 Oct 2023 11:39:56 +0000
Message-ID: <38676.c1779078142@nixpkgs.nixlore.dev>
In-Reply-To: <38676@nixpkgs.nixlore.dev>
References: <38676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38676#issuecomment-1779078142
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello ! I stumbled upon this issue while trying to add a container with a private network, so I'm not sure this issue is resolved: I still had to add `boot.kernelModules = [ "veth" ];` as @yvt suggested, which fixed the container startup.

Same here, still...
