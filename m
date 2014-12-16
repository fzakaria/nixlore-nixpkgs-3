From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow adding extra modules through environment
Date: Tue, 16 Dec 2014 18:00:58 +0000
Message-ID: <5358.c67202676@nixpkgs.nixlore.dev>
In-Reply-To: <5358@nixpkgs.nixlore.dev>
References: <5358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5358#issuecomment-67202676
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 Wouldn't it be nicer though if it was a module, rather than list of modules? Because that requires the user to create at least 2 files. On the other hand, if it's a single module, you can always import other modules from it.
