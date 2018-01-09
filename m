From: "kevin-hanselman" <kevin-hanselman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: support adding extra packages to service PATH
Date: Tue, 09 Jan 2018 02:13:29 +0000
Message-ID: <33439.c356158156@nixpkgs.nixlore.dev>
In-Reply-To: <33439@nixpkgs.nixlore.dev>
References: <33439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33439#issuecomment-356158156
X-GitHub-Login: kevin-hanselman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I guess what I'm getting at is that this pattern would have to be duplicated a hundred times or more to enable all the plugins in netdata. Because netdata prides itself on it's wealth of auto-detected plugins, I would argue for a simpler way to enable plugins (ideally, zero configuration). That is why I prefer my approach. If there's some middle ground to our two solutions, such as a more generic way to call `wrapProgram` with a bunch of binaries/libraries, I could get behind that. Thoughts?
