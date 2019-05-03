From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 0.91.4 -> 0.92.2
Date: Fri, 03 May 2019 13:58:11 +0000
Message-ID: <60217.c489104605@nixpkgs.nixlore.dev>
In-Reply-To: <60217@nixpkgs.nixlore.dev>
References: <60217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60217#issuecomment-489104605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juaningan I tested your config and added `builtins.trace` to see which packages are added to `componentBuildInputs`. `python-forecastio` was one of them. Are you sure your NixOS system is built from a Nixpkgs checkout with d280603bd18cb27ce2e6bf6a0f8a163d8568214f applied?
