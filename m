From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] prometheus-*: fixes to deal with goPackages multiple-outputs changes
Date: Sat, 29 Aug 2015 22:16:00 +0000
Message-ID: <9539.c136056938@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539#issuecomment-136056938
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should protobuf (the non-goPackages one) and vim also be moved to nativeBuildinputs as well?

I can start merging these into go-packages.nix after this set of changes, if that is where everything built with Go should live.
