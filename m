From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: realpath called with unchecked arguments nullifies Docker image building support on NixOS
Date: Thu, 15 Dec 2016 14:47:20 +0000
Message-ID: <21100.c267345033@nixpkgs.nixlore.dev>
In-Reply-To: <21100@nixpkgs.nixlore.dev>
References: <21100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21100#issuecomment-267345033
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there way too much shell in this module given the complexity of the task. Also that a virtual machine is spawned is sounds wasteful to me. If I would use it, I would rewrite in a different language, like I did for https://github.com/Mic92/nix2aci
