From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent: Limit the amount of time it keeps a key
Date: Mon, 17 Nov 2014 07:20:55 +0000
Message-ID: <4981.c63268094@nixpkgs.nixlore.dev>
In-Reply-To: <4981@nixpkgs.nixlore.dev>
References: <4981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4981#issuecomment-63268094
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not think of any security scenarios, but from user point of view `24h` default sounds fine to me (although maybe it's almost as "insecure" as the current state).
