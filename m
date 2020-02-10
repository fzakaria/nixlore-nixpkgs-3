From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.21 -> 1.5.22
Date: Mon, 10 Feb 2020 03:21:20 +0000
Message-ID: <79564.c583939085@nixpkgs.nixlore.dev>
In-Reply-To: <79564@nixpkgs.nixlore.dev>
References: <79564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79564#issuecomment-583939085
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build failure appears to be https://github.com/memcached/memcached/issues/598, which affects both 1.5.21 and 1.5.22. The fix should appear in 1.5.23.
