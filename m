From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: withPackages passthru for python console (closes #70986)
Date: Sat, 09 Nov 2019 17:43:24 +0000
Message-ID: <71989.c552121548@nixpkgs.nixlore.dev>
In-Reply-To: <71989@nixpkgs.nixlore.dev>
References: <71989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71989#issuecomment-552121548
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting, I'm not super familiar with spyder, but if you did want to use it as a dependency in other packages, then I would recommend against doing the withPackages, as this might break composibility with other python packages.

I will defer to @FRidh though, as he's more familiar with withPackages and it's implications
