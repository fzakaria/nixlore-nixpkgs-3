From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase depends on mariadb-server
Date: Fri, 04 Oct 2019 16:58:22 +0000
Message-ID: <69257.c538479000@nixpkgs.nixlore.dev>
In-Reply-To: <69257@nixpkgs.nixlore.dev>
References: <69257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69257#issuecomment-538479000
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking the liberty of removing blocker tag, because while annoying, it doesn't completely break anything. Would be happy to backport the fix once it's proven itself on master (the relevant staging merge seems to have been undone in f8a8fc6c7c079de430fa528f688ddac781bcef16).
