From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastavro: init at 0.22.9
Date: Fri, 31 Jan 2020 15:56:08 +0000
Message-ID: <78249.c580790568@nixpkgs.nixlore.dev>
In-Reply-To: <78249@nixpkgs.nixlore.dev>
References: <78249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78249#issuecomment-580790568
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can also disable selected tests if they require an expensive dependency. The main thing that I'm looking for with tests is some code coverage to ensure that something is broken when a user goes to use the package.
