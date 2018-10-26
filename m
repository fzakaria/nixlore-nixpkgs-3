From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.3.0
Date: Fri, 26 Oct 2018 15:04:20 +0000
Message-ID: <48714.c433439317@nixpkgs.nixlore.dev>
In-Reply-To: <48714@nixpkgs.nixlore.dev>
References: <48714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433439317
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently do not at all build the new UI. We need some extra patches for that.  So (Guesswork here) maybe it fallbacks to the old UI if the new UI isn't found?  In that case, we can just merge this as is, and add another patch later to add the new UI.
