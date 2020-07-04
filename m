From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualization: Options to add an extra disk in virtualbox VM
Date: Sat, 04 Jul 2020 15:14:08 +0000
Message-ID: <60246.c653777511@nixpkgs.nixlore.dev>
In-Reply-To: <60246@nixpkgs.nixlore.dev>
References: <60246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60246#issuecomment-653777511
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should do `extraDisks` with `attrOf` where the label is the key.
