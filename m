From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipelight: Add support for 32 bit linux.
Date: Mon, 16 Nov 2015 11:50:28 +0000
Message-ID: <9000.c157007017@nixpkgs.nixlore.dev>
In-Reply-To: <9000@nixpkgs.nixlore.dev>
References: <9000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9000#issuecomment-157007017
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's better to replace stdenv with stdenv_32bit rather than passing in both. I'll try building it like that.
