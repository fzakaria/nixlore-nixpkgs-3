From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love -> 0.10 added
Date: Mon, 15 Feb 2016 09:07:59 +0000
Message-ID: <12991.c184123252@nixpkgs.nixlore.dev>
In-Reply-To: <12991@nixpkgs.nixlore.dev>
References: <12991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12991#issuecomment-184123252
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only was there a new point release, but this also involved a new automagic based toolchain to preconfigure. Added this. The different versions allow people building packages with these different versions to pin to a specific version, as their API's are different and not every game will be updated.
