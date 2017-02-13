From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lmdb: split outputs, use shared library, etc.
Date: Mon, 13 Feb 2017 17:09:26 +0000
Message-ID: <22751.c279456004@nixpkgs.nixlore.dev>
In-Reply-To: <22751@nixpkgs.nixlore.dev>
References: <22751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22751#issuecomment-279456004
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat nope, I was tempted to force it to use an external one but it looked a bit messy so I left it simple for now. I think there's just an environment variable we need to define to force it to use the non-embedded one.
