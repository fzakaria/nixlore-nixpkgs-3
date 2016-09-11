From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus service
Date: Sun, 11 Sep 2016 21:18:10 +0000
Message-ID: <18298.c246205308@nixpkgs.nixlore.dev>
In-Reply-To: <18298@nixpkgs.nixlore.dev>
References: <18298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18298#issuecomment-246205308
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your changes, you have fixed 1.0 compatibility more thoroughly than we did. :+1: Other than that, we just moved the nix file to a new folder and added some exporters. This shouldn't be controversial and I'll push those later. 

Regarding 16.09, we have the consensus that adding new modules doesn't hurt, so we'll backport eventually. You already opened another PR for the node exporter #18515 which we also did. We also have a module for the nginx exporter and one for the alertmanager is coming up. I'd like to wait with backporting until we have all the components we want to support in place and in a sensible structure.
