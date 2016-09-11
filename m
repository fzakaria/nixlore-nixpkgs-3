From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beets: fix keyfinder plugin (did not work) and add copyartifacts plugin
Date: Sun, 11 Sep 2016 15:47:15 +0000
Message-ID: <18476.c246187130@nixpkgs.nixlore.dev>
In-Reply-To: <18476@nixpkgs.nixlore.dev>
References: <18476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18476#issuecomment-246187130
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch, what do you mean exactly?

Please, notice that in this PR:
- I fixed keyfinder, which you have to explicitly enable. And if you had it enabled and didn’t notice it didn’t work, you’re still covered, right? :smile_cat: 
- I added a new, external plugin, which you would have to explicitly enable in your configuration.

All in all, this PR has no impact on existing users. Arguably, if you want to add tests, they should be added in a separate PR.

Thank you!
