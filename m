From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add possibility to fetch release assets
Date: Wed, 15 Apr 2020 12:13:10 +0000
Message-ID: <85289.c614000476@nixpkgs.nixlore.dev>
In-Reply-To: <85289@nixpkgs.nixlore.dev>
References: <85289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85289#issuecomment-614000476
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I see your point, probably would make (more) sense.

@Mic92 I guess mostly convenience, since these URLs are kind of annoying too manually insert and construct every time. Also I guess you could argue the same thing for `fetchFromGitHub` in the first place, as you can also use `fetchzip` directly. Additionally I think this is a functionality packagers expect from `fetchFromGitHub` because intuitively it makes little sense why you can't download files using `fetchFromGitHub` listed directly next to files that you can.
