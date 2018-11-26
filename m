From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make the nixpkgs symlink permanent
Date: Mon, 26 Nov 2018 10:00:22 +0000
Message-ID: <51026.c441582309@nixpkgs.nixlore.dev>
In-Reply-To: <51026@nixpkgs.nixlore.dev>
References: <51026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51026#issuecomment-441582309
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, NIX_PATH is supposed to be something containing e.g. `nixpkgs=`. 

Not sure why you would want to break that and make things more complicated. The whole description of this issue is badly written and that alone should be enough reason to refuse to merge this. 

@zimbatm can you also unban me from discourse? I have done *nothing* wrong.
