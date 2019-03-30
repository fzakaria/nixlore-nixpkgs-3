From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Sat, 30 Mar 2019 10:26:13 +0000
Message-ID: <58557.c478231892@nixpkgs.nixlore.dev>
In-Reply-To: <58557@nixpkgs.nixlore.dev>
References: <58557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58557#issuecomment-478231892
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why this commit would do anything what so ever, but if you think it will help you to debug something... I'll trigger it for you.

@etu Yes, I know it's weird! I've been having a very tough time trying to update this derivation. Current thinking is that something has changed in Hydra and that this build will now fail on Darwin. I simply changed the hash of the derivation so that it builds again.

If this builds successfully, then I really am stumped, because it shouldn't work according to my understanding, but somehow, it's green and cached on master.
