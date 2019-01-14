From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: fix build
Date: Mon, 14 Jan 2019 22:08:37 +0000
Message-ID: <53967.c454180398@nixpkgs.nixlore.dev>
In-Reply-To: <53967@nixpkgs.nixlore.dev>
References: <53967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53967#issuecomment-454180398
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that I'm not 100% sure why this suddenly happened. The primary goal here is to fix the package build, either way this needs more cleanup in the long term (the CMake patch diverges too much from upstream, don't know how much this contributes to the current issues though).
