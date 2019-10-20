From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoliciousPluginOpenAPI: init at 2.17
Date: Sun, 20 Oct 2019 18:06:54 +0000
Message-ID: <71377.c544276474@nixpkgs.nixlore.dev>
In-Reply-To: <71377@nixpkgs.nixlore.dev>
References: <71377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71377#issuecomment-544276474
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp you just need to add `perlPreHook = "export LD=$CC";` to NetIDNEncode

And it will fixed a recurring failure on Hydra as a bonus :)
