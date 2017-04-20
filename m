From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Basic Darwin->Darwin cross support
Date: Thu, 20 Apr 2017 18:33:20 +0000
Message-ID: <25047.c295848677@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047#issuecomment-295848677
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll split off the first few lib changes. Those are easy cause they don't change any hashes. In the rest, turns out I am getting a native rebuild which is very odd. I'll beef up commit messages etc while fixing that. Sorry for the jumble, but I wrote all these changes *very* hastily to begin with 😁.
