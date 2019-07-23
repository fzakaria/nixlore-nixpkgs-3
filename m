From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: Emacs 27 derivation
Date: Tue, 23 Jul 2019 12:19:34 +0000
Message-ID: <65300.c514185395@nixpkgs.nixlore.dev>
In-Reply-To: <65300@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300#issuecomment-514185395
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also wondering how we should version the release, because at a guess we can't ask for `master` revision because the sha256 will fail. Right now my plan was to just periodically update the rev and sha, but there's _gotta be a better waaaaaaaaaaay_.

Perhaps you could do something similar to https://github.com/colemickens/nixpkgs-wayland
