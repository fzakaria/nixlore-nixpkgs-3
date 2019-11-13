From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.tensorflow: 1.14.0 -> 1.15.0
Date: Wed, 13 Nov 2019 17:50:06 +0000
Message-ID: <71282.c553523135@nixpkgs.nixlore.dev>
In-Reply-To: <71282@nixpkgs.nixlore.dev>
References: <71282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71282#issuecomment-553523135
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so the path doesn't exist. Its weird that the workaround is necessary at all. The best solution would probably be to fix the cudatoolkit 9 build to make the workaround unnecessary for both versions.

Do feel free to create a PR to fix this either in the tensorflow build or in the cudatoolkit build. If you do, ping me and I'll review (to the best of my ability, since I don't have a nvida card) :)
