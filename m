From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 08:06:24 +0000
Message-ID: <48596.c430531024@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430531024
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bin/speedtest``` and ```bin/speedtest-cli``` appear to be the same. We can simply drop one and just make it a symlink for compatibility.
