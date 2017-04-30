From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an errata section?
Date: Sun, 30 Apr 2017 13:40:15 +0000
Message-ID: <25300.c298233002@nixpkgs.nixlore.dev>
In-Reply-To: <25300@nixpkgs.nixlore.dev>
References: <25300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25300#issuecomment-298233002
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This falls in the category "our project has a too large scope, so let's fight the symptoms". The problem with the NixOS project is that while some core features related to the Linux kernel improve, the bulk of the work is in package maintenance, bumping versions, etc. That bulk of the work requires *way* too much attention that could be automated (and would be automated if NixOS was Google). 

Similarly, way too much time is spent on arguing about commits, while it's obvious that the project would be better off with those commits than without.

If the project was organised better, there would be no need to argue about commits. 

Related to scope management, we seem to package inferior products too. Sometimes, some solutions are simply better. Instead of allowing those inferior solutions to exist and take up resources, we should simply say that not everything is good enough to be packaged. I am sure you can come up with your own personal favorites regarding this.
