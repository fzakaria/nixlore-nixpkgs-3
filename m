From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Use nativeBuildInputs to specify binary build dependencies.
Date: Sun, 10 Mar 2019 01:53:05 +0000
Message-ID: <56991.c471238971@nixpkgs.nixlore.dev>
In-Reply-To: <56991@nixpkgs.nixlore.dev>
References: <56991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56991#issuecomment-471238971
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dnaq Thank you! Can confirm that this builds with cuda support and that support is there after building, 
```
>>> import torch
>>> torch.cuda.is_available()
True
```
Why not open a PR with this? It might be work in progress but is IMO much better than the current situation.
