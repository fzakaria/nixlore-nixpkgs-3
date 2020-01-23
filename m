From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: log multiple nix channels, fix nix path.
Date: Thu, 23 Jan 2020 00:15:45 +0000
Message-ID: <76585.c577447291@nixpkgs.nixlore.dev>
In-Reply-To: <76585@nixpkgs.nixlore.dev>
References: <76585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76585#issuecomment-577447291
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for merging, but I still needed to add gnutar (apparently will be fixed in nix 2.4, but in the meantime...) and git to PATH. And one more thing I forgot. I'll check our fork and send another PR tomorrow.

Sorry for not getting the patch ready in time for merge.
-- 
Enviado desde mi dispositivo Android con K-9 Mail. Por favor, disculpa mi brevedad.
