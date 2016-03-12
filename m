From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers with extraModules in host
Date: Sat, 12 Mar 2016 09:59:55 +0000
Message-ID: <13852.c195707963@nixpkgs.nixlore.dev>
In-Reply-To: <13852@nixpkgs.nixlore.dev>
References: <13852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13852#issuecomment-195707963
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is your container declarative or imperative? It looks like you've mixed these two configuration schemes. When created as described in your steps to reproduce everything should be fine because your container will be assigned an IPv4 during creation.
