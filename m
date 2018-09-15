From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: generate last_commit_position.h without git
Date: Sat, 15 Sep 2018 22:43:08 +0000
Message-ID: <46721.c421647760@nixpkgs.nixlore.dev>
In-Reply-To: <46721@nixpkgs.nixlore.dev>
References: <46721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46721#issuecomment-421647760
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We definitely should fix this in fetchgit too, but I still find it cleaner not having to drag whole repo as build source here.
