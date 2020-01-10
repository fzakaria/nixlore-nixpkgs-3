From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discordpy package broken
Date: Fri, 10 Jan 2020 19:20:52 +0000
Message-ID: <77457.c573170704@nixpkgs.nixlore.dev>
In-Reply-To: <77457@nixpkgs.nixlore.dev>
References: <77457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77457#issuecomment-573170704
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the package just needs to be updated, the current websockets release is 8.1.

https://github.com/Rapptz/discord.py/blob/master/requirements.txt
