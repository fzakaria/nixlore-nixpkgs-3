From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 22:17:00 +0000
Message-ID: <20317.c259824043@nixpkgs.nixlore.dev>
In-Reply-To: <20317@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#issuecomment-259824043
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also we don't appear to have many all caps packages. I think it would be most consistent to make the name lower case. Also you need to add the file to `all-packages.nix` with a line like `mar1d = callPackage ../games/mar1d {  };` Then you can build with `nix-build -A mar1d`
