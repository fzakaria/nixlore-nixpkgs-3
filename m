From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Thu, 12 Mar 2020 13:06:45 +0000
Message-ID: <82353.c598174682@nixpkgs.nixlore.dev>
In-Reply-To: <82353@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#issuecomment-598174682
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about keeping the `nextcloud` package, but but making it depend on the state version? This would give a default for people starting with a new installation.
