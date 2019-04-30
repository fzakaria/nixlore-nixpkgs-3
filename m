From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2_proxy: 20180325 -> 3.2.0
Date: Tue, 30 Apr 2019 10:18:38 +0000
Message-ID: <60233.r232092512@nixpkgs.nixlore.dev>
In-Reply-To: <60233@nixpkgs.nixlore.dev>
References: <60233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60233#pullrequestreview-232092512
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

looks like it uses dep to manage its dependencies, can you update deps.nix with https://github.com/nixcloud/dep2nix. Besides that, LGTM
