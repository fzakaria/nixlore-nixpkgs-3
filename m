From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 3.0.3 -> 3.1.1
Date: Sat, 28 Dec 2019 10:21:24 +0000
Message-ID: <76384.c569404621@nixpkgs.nixlore.dev>
In-Reply-To: <76384@nixpkgs.nixlore.dev>
References: <76384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76384#issuecomment-569404621
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an additional dependency (libXtst) that was not present in previous versions. And I had no clue how to just add this one to the set of dependencies imported from v1, so I copied everything...
