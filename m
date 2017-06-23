From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Fri, 23 Jun 2017 10:01:43 +0000
Message-ID: <26287.c310626086@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-310626086
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Won't that way also complicate users specifying their packages? For example, how'd I specify that I want libraries from package `foo` installed? Currently it's `libraries.packages = [ pkgs_multiarch.foo ]`. I still hope that we can figure out something better than all those `map (x : x.${system})`...
