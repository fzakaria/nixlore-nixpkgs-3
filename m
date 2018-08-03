From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Fri, 03 Aug 2018 06:21:23 +0000
Message-ID: <44347.c410156706@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-410156706
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack doesn't even explain why it's doing what it is doing in a comment in the source code. As such anyone who ever wants to implement a better method can only break everything else or hunt down GitHub (if that still is being used by the time someone gets around to implementing this). 

Just because the code is bad doesn't mean we need to make it worse. 

I am not a code owner, but that's how I -- as one of its users -- think about it.
