From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox sync module broken (fails to build)
Date: Fri, 05 May 2017 08:42:46 +0000
Message-ID: <25530.c299412617@nixpkgs.nixlore.dev>
In-Reply-To: <25530@nixpkgs.nixlore.dev>
References: <25530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25530#issuecomment-299412617
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be because sphinx depends on `requests2` while everything else wants `requests`.
