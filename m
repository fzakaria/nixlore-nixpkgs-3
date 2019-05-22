From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adds nodejs_latest packages
Date: Wed, 22 May 2019 00:35:16 +0000
Message-ID: <61838.c494608309@nixpkgs.nixlore.dev>
In-Reply-To: <61838@nixpkgs.nixlore.dev>
References: <61838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61838#issuecomment-494608309
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md you'll probably want to squash all the commits into one per package added, and have the commits be something along the lines of `nodejs-latest: init at v12` and `nodejs-slim-latest: init at v12`. I'm not 100% sure what the protocol for aliases are.
