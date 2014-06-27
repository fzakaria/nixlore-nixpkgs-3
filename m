From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default firewall drops Chromecast packets
Date: Fri, 27 Jun 2014 17:03:49 +0000
Message-ID: <3107.c47374732@nixpkgs.nixlore.dev>
In-Reply-To: <3107@nixpkgs.nixlore.dev>
References: <3107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3107#issuecomment-47374732
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for multicast, you can just allow 
-s 224.0.0.0/24 -j nixos-fw-accept
