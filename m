From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Stage 1 error : could not insert 'crc32c_intel': No such device
Date: Sun, 09 Jul 2017 19:40:26 +0000
Message-ID: <25734.c313949764@nixpkgs.nixlore.dev>
In-Reply-To: <25734@nixpkgs.nixlore.dev>
References: <25734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25734#issuecomment-313949764
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup I think the bug is that it is claimed to be an error, while it should be a warning.
