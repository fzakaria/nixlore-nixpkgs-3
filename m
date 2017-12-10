From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch 5.x not starting inside nixos-container
Date: Sun, 10 Dec 2017 04:18:34 +0000
Message-ID: <27788.c350524110@nixpkgs.nixlore.dev>
In-Reply-To: <27788@nixpkgs.nixlore.dev>
References: <27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27788#issuecomment-350524110
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this is still a problem, and I, too, work around it by setting `max_map_count` on the host.
