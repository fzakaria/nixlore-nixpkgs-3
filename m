From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: passthru image name and tag
Date: Sun, 08 Jul 2018 11:46:05 +0000
Message-ID: <43135.c403281981@nixpkgs.nixlore.dev>
In-Reply-To: <43135@nixpkgs.nixlore.dev>
References: <43135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43135#issuecomment-403281981
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo I might be missing something, but i do not see `imageName` and `imageTag` exposed using passthru, so i can't really do something like: `redis.image.fullName` or something like that?
