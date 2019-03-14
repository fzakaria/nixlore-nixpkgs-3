From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xlib: 0.17 -> 0.25, enable tests
Date: Thu, 14 Mar 2019 17:19:24 +0000
Message-ID: <57621.c472972839@nixpkgs.nixlore.dev>
In-Reply-To: <57621@nixpkgs.nixlore.dev>
References: <57621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57621#issuecomment-472972839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-review revealed a build failure of plover, caused by removing setuptools_scm from propagatedBuildInputs. That's fixed now.
