From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation: propagate system to nested configurations
Date: Thu, 05 Mar 2020 10:28:58 +0000
Message-ID: <81241.r369454153@nixpkgs.nixlore.dev>
In-Reply-To: <81241@nixpkgs.nixlore.dev>
References: <81241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81241#pullrequestreview-369454153
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This sounds good to me.

At one moment I was wondering whether the `nested.clone` got the correct `nixpkgs.system` value, but as it is inheriting the same modules, it should be overwritten the same way.

Thanks!
(PS: I would not have noticed this issue without seeing the notification on IRC.)

Reviewed-by: nbp <nbp@users.noreply.github.com>
