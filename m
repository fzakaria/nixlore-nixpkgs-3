From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gohufont: generate opentype files
Date: Fri, 07 Feb 2020 17:26:26 +0000
Message-ID: <75163.c583514276@nixpkgs.nixlore.dev>
In-Reply-To: <75163@nixpkgs.nixlore.dev>
References: <75163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75163#issuecomment-583514276
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the cause of the non determinism was an actual bug in fonttosfnt, which I should have fixed and reported [upstream](https://gitlab.freedesktop.org/xorg/app/fonttosfnt/merge_requests/6).
