From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Thu, 28 Jan 2016 14:27:53 +0000
Message-ID: <12653.c176207781@nixpkgs.nixlore.dev>
In-Reply-To: <12653@nixpkgs.nixlore.dev>
References: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653#issuecomment-176207781
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I see. I guess I think it would be better to just settle on the convention that the first output is the one we want in user envs, or install all outputs.
