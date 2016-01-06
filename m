From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux: translate kernel config to structured config
Date: Wed, 06 Jan 2016 03:44:16 +0000
Message-ID: <12158.c169213226@nixpkgs.nixlore.dev>
In-Reply-To: <12158@nixpkgs.nixlore.dev>
References: <12158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12158#issuecomment-169213226
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another version if anyone wants to take a look. I'd rather not make it fancy with the module system at this point, since I don't expect people to be tweaking it all that much, but I can start that process if y'all think it's worthwhile.

My main unknown about the module system is how to mark certain options as irrelevant for certain versions.
