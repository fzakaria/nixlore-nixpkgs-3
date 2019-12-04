From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-qt-apps-hook.sh: wrap binaries in ./sbin/
Date: Wed, 04 Dec 2019 17:26:13 +0000
Message-ID: <74990.c561753762@nixpkgs.nixlore.dev>
In-Reply-To: <74990@nixpkgs.nixlore.dev>
References: <74990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74990#issuecomment-561753762
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How I wish we had no explicit order for phases and hooks and instead used something like multiple dispatch to determine the ordering.
