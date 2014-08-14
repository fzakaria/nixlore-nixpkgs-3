From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Higan - new package (alpha stage!)
Date: Thu, 14 Aug 2014 22:42:54 +0000
Message-ID: <3506.c52254760@nixpkgs.nixlore.dev>
In-Reply-To: <3506@nixpkgs.nixlore.dev>
References: <3506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3506#issuecomment-52254760
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't like to patch the upstream sources, but it is almost necessary here: higan compiles cleanly, but the paths are hardcoded - I need to put the files in absolute locations as "/usr/share/...". 

I am working on it both sides (Nixpkgs and Higan).
