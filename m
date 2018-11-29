From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: init at 2.1
Date: Thu, 29 Nov 2018 23:13:54 +0000
Message-ID: <51244.c443029329@nixpkgs.nixlore.dev>
In-Reply-To: <51244@nixpkgs.nixlore.dev>
References: <51244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51244#issuecomment-443029329
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`platforms.linux` would still include `aarch64-linux`

You rather want `platforms.x86` (includes any i686/amd64, linux or darwin)
