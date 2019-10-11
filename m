From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.3.1 -> 1.4.0
Date: Fri, 11 Oct 2019 19:42:12 +0000
Message-ID: <70469.c541198639@nixpkgs.nixlore.dev>
In-Reply-To: <70469@nixpkgs.nixlore.dev>
References: <70469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70469#issuecomment-541198639
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'd propose to backport this even though it contains breaking changes: the old behavior for email activation (which used to rely on trusted_third_party_id_servers) will be disabled on hosted identity-servers (matrix.org, vector.im) in December 2019 (https://matrix.org/blog/2019/10/03/synapse-1-4-0-released), so the old behavior can't be supported after that.

Correct @Ma27, if they make a decision like this we unfortunately won't have any choice in the matter.
