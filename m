From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 390.87 -> 410.66
Date: Fri, 19 Oct 2018 09:16:56 +0000
Message-ID: <48661.c431299877@nixpkgs.nixlore.dev>
In-Reply-To: <48661@nixpkgs.nixlore.dev>
References: <48661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48661#issuecomment-431299877
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that v410 is now considered stable, so I would do 2 things:
- Choose a different version for the stable attribute depending on the platform (keep 390.87 for x86 users)
- Remove the beta version, since I understand there's no beta currently (be aware that there are references in the nvidia module and in all-packages)

In this way we keep a working default for both platforms
