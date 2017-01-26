From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird + enigmail fails decrypt/encrypt/sign message
Date: Thu, 26 Jan 2017 09:58:38 +0000
Message-ID: <22120.c275349729@nixpkgs.nixlore.dev>
In-Reply-To: <22120@nixpkgs.nixlore.dev>
References: <22120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22120#issuecomment-275349729
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on i3. I also just realised that I have no idea when my gpg agent is spawned; I don't see it mentioned in any of the files that start up my session. I suspect that it might be started by the client on demand. @Unode, what happens if you kill the running agent then try to use clients without manually restarting it? And do you know where the initially started agent keeps its sockets? (try `lsof -c gpg-agent`)
