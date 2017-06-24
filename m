From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set networking interface broadcast address
Date: Sat, 24 Jun 2017 11:11:27 +0000
Message-ID: <26809.c310832426@nixpkgs.nixlore.dev>
In-Reply-To: <26809@nixpkgs.nixlore.dev>
References: <26809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26809#issuecomment-310832426
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up using 
networking.localCommands to finish up the networking setup where there was no config option for ( such as broadcast ).
