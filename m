From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch 5.x not starting inside nixos-container
Date: Fri, 04 Dec 2020 08:34:01 +0000
Message-ID: <27788.c738644297@nixpkgs.nixlore.dev>
In-Reply-To: <27788@nixpkgs.nixlore.dev>
References: <27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27788#issuecomment-738644297
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @nh2 , im using the same configuration from @swistak35  as before: `boot.kernel.sysctl = {"vm.max_map_count" = 262144; };`
