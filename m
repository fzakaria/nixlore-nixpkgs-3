From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kubernetes: 1.4.6 -> 1.5.1
Date: Wed, 14 Dec 2016 12:36:11 +0000
Message-ID: <21125.c267023249@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125#issuecomment-267023249
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the VM state was tainted. After removing the `/tmp/vm-state-kubernetes` directory, that problem disappeared.
