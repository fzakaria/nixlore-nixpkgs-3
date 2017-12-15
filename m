From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-cash: 2.9.4 -> 3.0
Date: Fri, 15 Dec 2017 14:11:36 +0000
Message-ID: <32642.c352014926@nixpkgs.nixlore.dev>
In-Reply-To: <32642@nixpkgs.nixlore.dev>
References: <32642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32642#issuecomment-352014926
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that is good to know! I've force pushed a version without the `QT_QPA_PLATFORM_PLUGIN_PATH` variable. I verified that it does indeed run OK if I install the package to my profile.
