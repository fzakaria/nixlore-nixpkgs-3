From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch 5.x not starting inside nixos-container
Date: Thu, 10 Jun 2021 12:10:26 +0000
Message-ID: <27788.c858566394@nixpkgs.nixlore.dev>
In-Reply-To: <27788@nixpkgs.nixlore.dev>
References: <27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27788#issuecomment-858566394
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nh2,

Sorry it took me so long. I have not followed github notifications close enough.

> Close with the workaround being good enough, or document it somewhere?

Yes, that would be great!

> Or is there a way to allow containers to change the `vm.max_map_count`?

I have no idea but even if there was I wouldn't change it just for es installation. A warning would do. E.g. es installation package could warn user in case `vm.max_map_count` setting has wrong value during installation.
