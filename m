From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Include xclip in the PATH for pass
Date: Fri, 06 Jun 2014 09:52:40 +0000
Message-ID: <2840.c45320442@nixpkgs.nixlore.dev>
In-Reply-To: <2840@nixpkgs.nixlore.dev>
References: <2840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2840#issuecomment-45320442
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xclip is a pretty heavy dependency - it pulls in X11. Not sure if we really should add this.
