From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Fri, 20 Dec 2019 02:04:06 +0000
Message-ID: <67494.c567755761@nixpkgs.nixlore.dev>
In-Reply-To: <67494@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#issuecomment-567755761
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

personally, I would either do `doCheck = stdenv.isLinux` or `meta.platforms = platforms.linux`. The meta platform is probably more appropriate if we don't have some other form of testing.
