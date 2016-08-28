From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-image module: add virtualBoxImage
Date: Sun, 28 Aug 2016 15:54:53 +0000
Message-ID: <17587.c242982138@nixpkgs.nixlore.dev>
In-Reply-To: <17587@nixpkgs.nixlore.dev>
References: <17587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17587#issuecomment-242982138
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If vmdk can be easily extracted from OVA and Virtualbox can use vmdk with no problems, then it might be better to have all this logic on NixOps side.

Closing in favor of https://github.com/NixOS/nixops/pull/496
