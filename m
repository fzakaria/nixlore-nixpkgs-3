From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: use a meaningful name
Date: Fri, 21 Jun 2019 04:52:20 +0000
Message-ID: <63596.c504288330@nixpkgs.nixlore.dev>
In-Reply-To: <63596@nixpkgs.nixlore.dev>
References: <63596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63596#issuecomment-504288330
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. I think there was the idea that upstream repo names sometimes change (which causes a rebuild if the repo name is included into the source derivation name). Should we check how often this happens in practice in Nixpkgs?
