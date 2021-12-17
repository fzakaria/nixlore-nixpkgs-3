From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempting to add Darwin support for QGIS
Date: Fri, 17 Dec 2021 14:41:41 +0000
Message-ID: <71398.c996773695@nixpkgs.nixlore.dev>
In-Reply-To: <71398@nixpkgs.nixlore.dev>
References: <71398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71398#issuecomment-996773695
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note -- I've prepared a patch that enables a `grass`-enabled make on top of #150595 and #150286 to work (see https://github.com/NixOS/nixpkgs/pull/150286#issuecomment-996769779), but I am still having trouble with the final linking of libraries and install of the `.app`.
