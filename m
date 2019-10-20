From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoliciousPluginOpenAPI: init at 2.17
Date: Sun, 20 Oct 2019 18:43:44 +0000
Message-ID: <71377.c544279943@nixpkgs.nixlore.dev>
In-Reply-To: <71377@nixpkgs.nixlore.dev>
References: <71377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71377#issuecomment-544279943
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b I've added `perlPreHook = "export LD=$CC";` in this commit. Would you rather have it as a separate commit/pr?
