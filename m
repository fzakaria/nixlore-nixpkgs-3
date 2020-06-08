From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `arcan` and `durden`
Date: Mon, 08 Jun 2020 22:41:20 +0000
Message-ID: <49626.c640924914@nixpkgs.nixlore.dev>
In-Reply-To: <49626@nixpkgs.nixlore.dev>
References: <49626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49626#issuecomment-640924914
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the keyboard and mouse to work when not running as root, just add the user running `arcan` to the `input` group.
