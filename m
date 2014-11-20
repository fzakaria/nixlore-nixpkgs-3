From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmq: fix checking
Date: Thu, 20 Nov 2014 11:31:10 +0000
Message-ID: <5059.c63795520@nixpkgs.nixlore.dev>
In-Reply-To: <5059@nixpkgs.nixlore.dev>
References: <5059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5059#issuecomment-63795520
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar we prefer only stable releases in nixpkgs, especially for something called "zmq" in `all-packages.nix`. Packaging it on your own shouldn't be a problem, the package is easy.
