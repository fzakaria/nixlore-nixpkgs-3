From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nginxModules: update and add nginx modules
Date: Wed, 22 May 2019 17:01:41 +0000
Message-ID: <59949.c494888024@nixpkgs.nixlore.dev>
In-Reply-To: <59949@nixpkgs.nixlore.dev>
References: <59949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59949#issuecomment-494888024
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin it looks like `nginxModules.dav` update broke the build of `tengine`
See: https://hydra.nixos.org/build/93598570 (first failing build on x86_64)
