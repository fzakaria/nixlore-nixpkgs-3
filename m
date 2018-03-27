From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Drop qt-5.9
Date: Tue, 27 Mar 2018 14:04:25 +0000
Message-ID: <37899.c376537213@nixpkgs.nixlore.dev>
In-Reply-To: <37899@nixpkgs.nixlore.dev>
References: <37899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37899#issuecomment-376537213
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5.9 is the latest LTS - I think we should keep carrying it.

In the past, I have advocated for keeping the latest branch and the latest LTS branch as these are what Qt upstream officially supports. There are other reasons to keep it: some people use Nix for Qt development, for instance. So I would prefer to keep it until a new LTS comes out.
