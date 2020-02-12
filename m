From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo requires binutils
Date: Wed, 12 Feb 2020 09:39:18 +0000
Message-ID: <79590.c585117598@nixpkgs.nixlore.dev>
In-Reply-To: <79590@nixpkgs.nixlore.dev>
References: <79590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79590#issuecomment-585117598
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a bug. This looks like ```ar``` is a dependency of ureq?
