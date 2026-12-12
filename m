From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bulwark: 1.14.2 -> 1.24.0, nixos/bulwark: update & improve module, add themes support, bulwark-plugins: add missing plugins from extension store, update
Date: Sat, 12 Dec 2026 08:43:42 +0000
Message-ID: <574920.c7648534422@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7648534422
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212084342.qgiB3PF9QINq63xvWiKXgy1LwNs2XlHUiumqT8L0HdU@z>

Continuing the topic, I do not see any reason why the admin should be involved in the key creation, nixos should generate a key when it's not specified and place it in a default directory. Of course if admin wants to specify it from his secrets, he should still be able to.
