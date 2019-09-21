From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: simplify setupHook
Date: Sat, 21 Sep 2019 12:30:01 +0000
Message-ID: <68614.c533794364@nixpkgs.nixlore.dev>
In-Reply-To: <68614@nixpkgs.nixlore.dev>
References: <68614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68614#issuecomment-533794364
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. It never used it's arguments so there was little point of it being an env hook to begin with.
