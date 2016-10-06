From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idrisPackages.optparse: init at 2016-06-18 [wip]
Date: Thu, 06 Oct 2016 11:24:58 +0000
Message-ID: <19018.c251935524@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018#issuecomment-251935524
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, optparse.ipkg just has `opts = "-p lens -p wlpprint"` instead of listing dependencies, bifunctors is a transitive dep via lens. I'm not sure if listing dependencies would work either, you may need to manually specify bifunctors even though it's transitive.
