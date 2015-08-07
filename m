From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reverse_proxy module: helper to run nginx as reverse proxy
Date: Fri, 07 Aug 2015 06:49:33 +0000
Message-ID: <9103.c128614372@nixpkgs.nixlore.dev>
In-Reply-To: <9103@nixpkgs.nixlore.dev>
References: <9103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9103#issuecomment-128614372
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this would help cut down the size of a lot of my configuration - until I needed to modify or adjust something (extraConfig needed). Also, how does this interact with the normal nginx configuration? It doesn't seem to add to it, but replace it.
