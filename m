From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable Vault UI
Date: Thu, 25 Oct 2018 11:06:38 +0000
Message-ID: <49082.c433009130@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433009130
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem is that some of the dependencies of Vault's UI are not on `npm` but are on `github` instead.  But I could see if I can try to split that up someway.

_edit_: apparently `npm2nix` does support this!

I'll have a look today. Lets hope `consul` and `vault` use the same package versions :)
