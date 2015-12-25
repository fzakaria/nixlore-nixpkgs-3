From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: add initial pulseaudio support
Date: Fri, 25 Dec 2015 05:01:52 +0000
Message-ID: <11927.c167193242@nixpkgs.nixlore.dev>
In-Reply-To: <11927@nixpkgs.nixlore.dev>
References: <11927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11927#issuecomment-167193242
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pulling in pulse doesn't enable it, right? I don't think making it optional like this is a good idea, pulse users (90%+ anyway) would have to build wine now.
