From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus/alertmanager: use DynamicUser instead of nobody
Date: Wed, 10 Apr 2019 15:40:05 +0000
Message-ID: <59270.c481744037@nixpkgs.nixlore.dev>
In-Reply-To: <59270@nixpkgs.nixlore.dev>
References: <59270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59270#issuecomment-481744037
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we could just keep the `user` and `group` options. Though I am not sure if that adds anything in the case of `DynamicUser`. Pinging @flokli for opinion
