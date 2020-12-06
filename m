From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch 5.x not starting inside nixos-container
Date: Sun, 06 Dec 2020 01:01:37 +0000
Message-ID: <27788.c739438493@nixpkgs.nixlore.dev>
In-Reply-To: <27788@nixpkgs.nixlore.dev>
References: <27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27788#issuecomment-739438493
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ktor Sorry, I misunderstood your message 

> It works now on 20.03 and was working on 19.09 with configuration from @swistak35 mentioned above

as "It works now on 20.03 [without additional configuration]".

What shall we do here? Close with the workaround being good enough, or document it somewhere? Or is there a way to allow containers to change the `vm.max_map_count`?
