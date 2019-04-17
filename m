From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exercism: 3.0.9 -> 3.0.11
Date: Wed, 17 Apr 2019 14:11:45 +0000
Message-ID: <59688.c484106918@nixpkgs.nixlore.dev>
In-Reply-To: <59688@nixpkgs.nixlore.dev>
References: <59688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59688#issuecomment-484106918
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deps.nix lists the dependencies of a go project, and should be regenerated when these change. 
In this case I was referring to the [Gopkg.lock]( https://github.com/exercism/cli/blob/v3.0.11/Gopkg.lock) which exercism used to [manage its dependencies](https://golang.github.io/dep/docs/Gopkg.lock.html), since it didn't change between those releases, it wasn't necessary to regenerate deps.nix
