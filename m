From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nettools for Darwin
Date: Thu, 07 Jul 2016 14:01:55 +0000
Message-ID: <16764.c231086486@nixpkgs.nixlore.dev>
In-Reply-To: <16764@nixpkgs.nixlore.dev>
References: <16764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16764#issuecomment-231086486
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should definitely be possible to package network_cmds but if people expect it to behave like similar tools from linux they'll be disappointed. `hostname` and `ifconfig` are probably similar, but `netstat` and `route` are pretty different; no idea about the other ones.
