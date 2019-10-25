From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 25 Oct 2019 15:56:09 +0000
Message-ID: <68327.r307300403@nixpkgs.nixlore.dev>
In-Reply-To: <68327@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#pullrequestreview-307300403
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
* removed redundant default attributes
* `flip map` -> `forEach`
* renamed module to `moinmoin`
* moved underlay initialization from tmpfiles to preStart
* added note about creating user accounts

PTAL @aanderse
