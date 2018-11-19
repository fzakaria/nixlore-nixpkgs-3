From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: support package=mysql57
Date: Mon, 19 Nov 2018 16:01:24 +0000
Message-ID: <49735.c439944483@nixpkgs.nixlore.dev>
In-Reply-To: <49735@nixpkgs.nixlore.dev>
References: <49735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49735#issuecomment-439944483
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm well upstream's change seems like a sensible one then. Maybe we should do some `stateVersion`-based logic here so that we default to a secure config on nixos in future too.

cc @thoughtpolice mariadb maintainer
