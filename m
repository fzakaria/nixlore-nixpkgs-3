From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add custom bluetooth configuration (bluez)
Date: Fri, 18 Nov 2016 15:04:12 +0000
Message-ID: <20377.c261553010@nixpkgs.nixlore.dev>
In-Reply-To: <20377@nixpkgs.nixlore.dev>
References: <20377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20377#issuecomment-261553010
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have hoped that somebody could point me to an existing solution, because I would guess that this is not an unusual scenario.

@mkawalec Good idea, but if you generate the user-specified config file then you have to include the file in the main-config file from the build which changes the build and leads to re-builds, or is there something I don't see?
