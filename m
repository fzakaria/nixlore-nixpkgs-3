From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: init at 2.1
Date: Thu, 29 Nov 2018 22:23:01 +0000
Message-ID: <51244.c443016201@nixpkgs.nixlore.dev>
In-Reply-To: <51244@nixpkgs.nixlore.dev>
References: <51244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51244#issuecomment-443016201
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds of the bot are sandboxed on Linux (it's the default since NixOS 18.09) and succeeded

It seems safe to restrict platforms to x86 because it fails on ARM.
