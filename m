From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: add initial pulseaudio support
Date: Fri, 25 Dec 2015 18:01:08 +0000
Message-ID: <11927.c167254707@nixpkgs.nixlore.dev>
In-Reply-To: <11927@nixpkgs.nixlore.dev>
References: <11927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11927#issuecomment-167254707
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've test built the patch with current wine-staging, and it works fine for me. Funny thing though: I get a pulseaudio output, even with the former build, as well as concurrent sound output. Anybody else seeing this?
