From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Fri, 05 Dec 2014 20:36:34 +0000
Message-ID: <4594.c65850561@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594#issuecomment-65850561
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will make service abstraction layer on nixup, that nixos systemd will be able to reuse. Do you think this is a good way to go? I really need service abstraction layer for user services and docker services, everything else are just hacks to adapt systemd interface for other process managers(docker, supervisord). The idea is to port all relevant services from nixos to nixup and then reuse these in nixos.
