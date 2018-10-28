From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixdoc: init at 1.0.1
Date: Sun, 28 Oct 2018 18:49:19 +0000
Message-ID: <49353.c433731120@nixpkgs.nixlore.dev>
In-Reply-To: <49353@nixpkgs.nixlore.dev>
References: <49353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49353#issuecomment-433731120
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changed it back to `buildRustPackage` to reduce the expression size (25 lines instead of 866 lines) https://github.com/Mic92/nixpkgs/commit/064f35037aaa007487a26637c18a45edcbee6759

For Carnix I still want to see better sharing of nix expressions between packages to widely use it in nixpkgs.
