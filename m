From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Sun, 01 Jul 2018 02:27:27 +0000
Message-ID: <42832.c401578641@nixpkgs.nixlore.dev>
In-Reply-To: <42832@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#issuecomment-401578641
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has to be a better way of templating files than inlining them in the nix file and editing it with `sed`.
