From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubber: 1.3 -> 1.4
Date: Mon, 02 Jan 2017 14:55:02 +0000
Message-ID: <21565.c269982397@nixpkgs.nixlore.dev>
In-Reply-To: <21565@nixpkgs.nixlore.dev>
References: <21565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21565#issuecomment-269982397
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, I ripped out the ```pypkgs``` variable as requested. I personally think it is less intuitive to use ```pythonPackages``` as a local variable, so then we're better off without IMHO.
