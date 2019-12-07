From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Sat, 07 Dec 2019 17:11:57 +0000
Message-ID: <74874.c562869096@nixpkgs.nixlore.dev>
In-Reply-To: <74874@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#issuecomment-562869096
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I was wrong about the backport, it seems as the lazy loading of libcanberra has been introduced in 0.15.0 (previously it was a build dependency): https://github.com/kovidgoyal/kitty/issues/2089
