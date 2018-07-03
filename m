From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: per-interface port options
Date: Tue, 03 Jul 2018 15:20:18 +0000
Message-ID: <41222.c402194842@nixpkgs.nixlore.dev>
In-Reply-To: <41222@nixpkgs.nixlore.dev>
References: <41222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41222#issuecomment-402194842
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the tests `firewall`, `networking.scripted.static` and `containers-restart_networking` locally, the first 2 still succeed and the third one never succeeded to start with.
