From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby depends on gcc at runtime (through groff)
Date: Mon, 31 Oct 2016 21:16:38 +0000
Message-ID: <20027.c257423119@nixpkgs.nixlore.dev>
In-Reply-To: <20027@nixpkgs.nixlore.dev>
References: <20027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20027#issuecomment-257423119
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I'll push a fix soon that kills it. Takes the closure down by 60MB or so, but it's still 140MB 😦
