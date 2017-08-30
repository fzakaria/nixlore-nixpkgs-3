From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Deduplicate some filterSource invocations
Date: Wed, 30 Aug 2017 00:45:55 +0000
Message-ID: <28722.c325844953@nixpkgs.nixlore.dev>
In-Reply-To: <28722@nixpkgs.nixlore.dev>
References: <28722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28722#issuecomment-325844953
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra why would .o and .so files end up in nixpkgs btw? https://github.com/NixOS/nixpkgs/commit/de9ed78ab2e774d65bcab74c56cdc01dbde4cdec

Edit: @grahamc points out on IRC that `cleanSource` might be used outside of nixpkgs, so it all makes sense 😄
