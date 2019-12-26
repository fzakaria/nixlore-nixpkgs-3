From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] offlineimap: add proxy dependency
Date: Thu, 26 Dec 2019 09:28:45 +0000
Message-ID: <76347.c569022837@nixpkgs.nixlore.dev>
In-Reply-To: <76347@nixpkgs.nixlore.dev>
References: <76347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76347#issuecomment-569022837
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the proxy is a standard configuration option, I think this dependency should be added by default. Could you compare the closure size before and after adding it to the derivation (`nix path-info -S ./result`)?
