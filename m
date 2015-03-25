From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 25 Mar 2015 09:41:12 +0000
Message-ID: <6662.c85957900@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85957900
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin The SSH host key sent via the user data is temporary: https://github.com/NixOS/nixops/commit/f6663b456a5eef3da5d5e5baa7e46ab33b236b04
