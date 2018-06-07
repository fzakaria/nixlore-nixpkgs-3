From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Thu, 07 Jun 2018 15:23:02 +0000
Message-ID: <20649.c395461001@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-395461001
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mnacamura Yes! They provide julia dependencies there, there's still not yet a common way to define binary dependencies for what I know  (they should be moving to BinaryBuilder.jl/BinDeps2.jl). I'll try to port your script to Uncurated registry this evening if I have time. I think trying to be compatible with both 0.6 and 0.7 simultaneously is not worth the effort, what do you think?
