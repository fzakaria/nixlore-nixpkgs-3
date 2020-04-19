From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Sun, 19 Apr 2020 19:56:30 +0000
Message-ID: <85567.c616215433@nixpkgs.nixlore.dev>
In-Reply-To: <85567@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#issuecomment-616215433
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a useful way of mitigating more severe problems when an attacker has already gained some access, so I'd keep it but people using the lua module should know that it breaks the module.
