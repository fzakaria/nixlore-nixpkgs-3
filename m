From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brotli: 0.6.0 -> 1.0.1
Date: Wed, 29 Nov 2017 00:58:23 +0000
Message-ID: <32123.r79708548@nixpkgs.nixlore.dev>
In-Reply-To: <32123@nixpkgs.nixlore.dev>
References: <32123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32123#pullrequestreview-79708548
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have redone this PR such as not to break anything, including `nginxStable { modules = [ nginxModules.brotli ]; }`, and consider it ready.

Reviewed-by: orivej <orivej@users.noreply.github.com>
