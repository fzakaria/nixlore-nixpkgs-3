From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshuttle won't build on Darwin
Date: Wed, 26 Jul 2017 02:37:04 +0000
Message-ID: <27643.c317930103@nixpkgs.nixlore.dev>
In-Reply-To: <27643@nixpkgs.nixlore.dev>
References: <27643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27643#issuecomment-317930103
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like tests shouldn't rely on the host's network configuration, especially since that'll break when we turn the Darwin sandbox back on. I'm surprised this works on Linux, come to think of it.
