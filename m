From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `arcan` and `durden`
Date: Fri, 13 Mar 2020 01:42:01 +0000
Message-ID: <49626.c598507552@nixpkgs.nixlore.dev>
In-Reply-To: <49626@nixpkgs.nixlore.dev>
References: <49626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49626#issuecomment-598507552
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there @colemickens and @gazally! Wish I had found this thread earlier. I had a go at packaging Arcan at [egasimus/arcan-nix](https://github.com/egasimus/arcan-nix). It builds, however it still has some rough edges at runtime (most glaringly, mouse and keyboard don't work if not running as root - addressing that now).

I'm going to study what the two of you have discovered so far, and maybe we can join forces in bringing this very interesting piece of software to the Nix ecosystem.
