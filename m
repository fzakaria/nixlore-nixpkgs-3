From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: custom pre- and post-procesing for docker images
Date: Mon, 23 Oct 2017 17:40:44 +0000
Message-ID: <30725.c338739105@nixpkgs.nixlore.dev>
In-Reply-To: <30725@nixpkgs.nixlore.dev>
References: <30725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30725#issuecomment-338739105
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternately, if we didn't tar them up at all, the store optimization/hardlinking process could save a ton of space
