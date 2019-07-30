From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fractal: 4.0.0 -> 4.2.0
Date: Tue, 30 Jul 2019 20:59:15 +0000
Message-ID: <65610.c516593408@nixpkgs.nixlore.dev>
In-Reply-To: <65610@nixpkgs.nixlore.dev>
References: <65610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65610#issuecomment-516593408
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, looks the like the tests timed out. Not sure if they're actually doing what they should?
From what I can tell they're running the cargo tests within meson now.

Edit: it appears there's timeouts for the tests upstream with GitLab's CI...
