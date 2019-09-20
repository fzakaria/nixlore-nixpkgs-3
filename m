From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 15:35:10 +0000
Message-ID: <69131.c533603898@nixpkgs.nixlore.dev>
In-Reply-To: <69131@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#issuecomment-533603898
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xzfc Great work! This is doubly useful for a) making things fast b) convincing people we need to stop using bash. I heartily approve of both.

Now that it's clear we don't need to support bash 3. Let's also use `-A` associative arrays rather than the glob dedup trick.
