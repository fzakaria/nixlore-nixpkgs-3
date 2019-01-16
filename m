From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] mate updates and downgrades
Date: Wed, 16 Jan 2019 08:11:35 +0000
Message-ID: <53944.c454688963@nixpkgs.nixlore.dev>
In-Reply-To: <53944@nixpkgs.nixlore.dev>
References: <53944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53944#issuecomment-454688963
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: Does user config remain compatible if you run 1.21? If it does some sort of schema upgrades that make a downgrade impossible that would be a pain…

This was a thought that I was also having.
I'm not sure where I can look to see if this would be a problem, but the best I could do is simulate this upgrade from within a vm and see if we have problems.

Or find someone who currently uses mate on 18.09 who'd be willing to test this.
