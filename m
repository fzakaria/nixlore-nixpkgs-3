From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Php not working with nginx
Date: Sun, 02 Feb 2020 21:50:01 +0000
Message-ID: <79081.c581181273@nixpkgs.nixlore.dev>
In-Reply-To: <79081@nixpkgs.nixlore.dev>
References: <79081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79081#issuecomment-581181273
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config doesn't even mention the `fastcgi` configuration for the `goblinmc.fr` vhost. I think the issue here is that your virtual host function will simply override whatever `extraConfig` you pass for a specific vhost. That's apart from the issue I mentioned earlier.
