From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.atom: init at 0.4.1
Date: Fri, 12 Oct 2018 18:43:38 +0000
Message-ID: <48133.c429422118@nixpkgs.nixlore.dev>
In-Reply-To: <48133@nixpkgs.nixlore.dev>
References: <48133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48133#issuecomment-429422118
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I had tried using `fetchFromGitHub` instead of `fetchPypi`, and while that does indeed include the tests in the tarball it still wasn't running them.
