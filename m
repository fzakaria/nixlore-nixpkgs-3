From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 4.1.3 -> 4.1.4
Date: Sat, 06 Apr 2019 02:25:37 +0000
Message-ID: <59039.c480466706@nixpkgs.nixlore.dev>
In-Reply-To: <59039@nixpkgs.nixlore.dev>
References: <59039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59039#issuecomment-480466706
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Unfortunately, I don't think there is much hope for my bot to handle this kind of derivation soon. It currently bails out if there are multiple fetchers in the same file. Also, I only run all my checks on x86_64, so it would be hard to check all the fetchers are working.
