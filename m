From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: delete unused versions 1.42.0, 1.48.0, and 1.49.0 as well as 1.49.0-headers
Date: Sun, 01 Jul 2012 20:22:02 +0000
Message-ID: <27.c6696619@nixpkgs.nixlore.dev>
In-Reply-To: <27@nixpkgs.nixlore.dev>
References: <27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27#issuecomment-6696619
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened a pull request which pinned boost to version 1.49 for ardour3-svn. I didn't try any earlier versions, but there is a compilation error with boost 1.5:

http://hydra.nixos.org/build/2737557

I could try 1.47 to see if that works, but perhaps it is better to use the most recent version available. What do you think?
