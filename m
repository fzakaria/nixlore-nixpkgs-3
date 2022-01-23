From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 23 Jan 2022 16:59:12 +0000
Message-ID: <59211.c1019525077@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-1019525077
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>problem of rights on the folder generate

I've reread that thread and I cannot find an explanation of the permission issue you're having. Can you clarify? I suppose you mean that you can't get systemd to generate a folder that belongs to the dynamic user, *yet* is readable by `matrix-synapse` so it can be included?
