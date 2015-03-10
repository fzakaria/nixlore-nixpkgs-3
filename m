From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add x11 service for unclutter
Date: Tue, 10 Mar 2015 09:25:44 +0000
Message-ID: <6724.c78019880@nixpkgs.nixlore.dev>
In-Reply-To: <6724@nixpkgs.nixlore.dev>
References: <6724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6724#issuecomment-78019880
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be ok with this, but I'd like to understand if there's a way to plug this kind of services into a running X session. Putting it as system service seems wrong to me. What about an xdg autostart? Or what about `displayManager.sessionCommands` ?
