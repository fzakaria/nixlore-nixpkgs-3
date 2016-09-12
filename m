From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beets: fix keyfinder plugin (did not work) and add copyartifacts plugin
Date: Mon, 12 Sep 2016 20:19:21 +0000
Message-ID: <18476.c246478169@nixpkgs.nixlore.dev>
In-Reply-To: <18476@nixpkgs.nixlore.dev>
References: <18476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18476#issuecomment-246478169
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch, I’d really like to see some tests, too, but I guess I’m not competent enough to decide on how they should look like for an app like beats. :-)

I suggest we check this one manually (I’ve been successfully using this setup for a few days now and it works flawlessly) and then, having well-thought-out tests for the whole app as an example, I’d be more than happy to provide tests for keyfinder and copyartifacts in the same manner.

@aszlig, @joachifm, what do you think? Is it an acceptable strategy for a newbie contributor?
