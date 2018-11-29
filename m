From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.3 -> 4.1.4
Date: Thu, 29 Nov 2018 21:20:57 +0000
Message-ID: <51242.c442997367@nixpkgs.nixlore.dev>
In-Reply-To: <51242@nixpkgs.nixlore.dev>
References: <51242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51242#issuecomment-442997367
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"policy" is that it's advised to tweak and test locally before pushing a build to ofBorg's Darwin builder.
Do you have a way to try and build it on macOS on your own?

There should be a way to make it work but it might need some tweaking and some (optionals) Darwin-specific build inputs. It would also require making some configure flags optionals on platform (`--enable-systemd`)
