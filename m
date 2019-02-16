From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: Use nx-libs instead of nxproxy
Date: Sat, 16 Feb 2019 11:47:57 +0000
Message-ID: <55896.c464340127@nixpkgs.nixlore.dev>
In-Reply-To: <55896@nixpkgs.nixlore.dev>
References: <55896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55896#issuecomment-464340127
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's only because the name only exists as an alias now, but this callPackage still depended on it. I think this should suffice to fix it. :)
