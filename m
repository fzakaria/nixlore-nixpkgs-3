From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 15:54:07 +0000
Message-ID: <22098.c289815999@nixpkgs.nixlore.dev>
In-Reply-To: <22098@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#issuecomment-289815999
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that build-presets.ini seems like a maintenance nightmare, especially if upstream evolves the format or options available. If we're making changes to it, can we just bundle a patch to the upstream file to make it clearer what we care about and what doesn't matter?

Apart from that it looks good
