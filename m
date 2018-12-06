From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Thu, 06 Dec 2018 10:19:55 +0000
Message-ID: <51551.r182168172@nixpkgs.nixlore.dev>
In-Reply-To: <51551@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#pullrequestreview-182168172
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would rather prefer starting nginx as root then having a setuid binary, where every member of the `nginx` group could start nginx as the nginx user.
