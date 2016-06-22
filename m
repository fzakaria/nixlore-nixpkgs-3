From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] NetworkManager & plugins: upgrade to 1.2
Date: Wed, 22 Jun 2016 14:16:35 +0000
Message-ID: <16412.c227757838@nixpkgs.nixlore.dev>
In-Reply-To: <16412@nixpkgs.nixlore.dev>
References: <16412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16412#issuecomment-227757838
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz great work :+1: 
You may want to cherry-pick my commits from https://github.com/groxxda/nixpkgs/commits/bump/networkmanager :

https://github.com/groxxda/nixpkgs/commit/522bf9a32f439e1db56e7451728aa574eb1a6b70 should work but i'm running into a linking failure: nmcli can't find expat (this previously got propagated from dbus through glib_dbus) - i can't find a mention of expat as a dependency though. Maybe I'm reading the changelog wrong here?
