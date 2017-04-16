From: "snyh" <snyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: fix preFixup failing
Date: Sun, 16 Apr 2017 10:14:47 +0000
Message-ID: <24942.c294344158@nixpkgs.nixlore.dev>
In-Reply-To: <24942@nixpkgs.nixlore.dev>
References: <24942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24942#issuecomment-294344158
X-GitHub-Login: snyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only the main package would build a program to $out/bin.  all other go package except main package type would cause this build phase failed.Is it the buildGoPackage designed only for a go main package?
