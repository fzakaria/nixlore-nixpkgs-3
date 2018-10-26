From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable Vault UI
Date: Fri, 26 Oct 2018 16:01:08 +0000
Message-ID: <49082.c433457824@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433457824
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `consul` simply vendors the UI assets in their Repo: https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433454834 . This makes building `consul` a breeze.

I've asked upstream if they would consider doing something similar to `vault`. This means we wouldn't have to vendor 12k lines of yarn dependencies.   https://github.com/hashicorp/vault/issues/5622
