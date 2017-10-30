From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: fix patch hash
Date: Mon, 30 Oct 2017 18:39:23 +0000
Message-ID: <30992.c340543695@nixpkgs.nixlore.dev>
In-Reply-To: <30992@nixpkgs.nixlore.dev>
References: <30992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30992#issuecomment-340543695
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That hash was generated with patchutils 0.3.4 which existed between #24825 and https://github.com/NixOS/nixpkgs/commit/814772e93e1dd38d0a097521296350e7e0be4926

Thank you! How do you systematically find broken hashes?
