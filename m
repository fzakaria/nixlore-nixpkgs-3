From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-crecord: switch to same revision, but fetched properly using fetchhg
Date: Mon, 25 Jan 2016 14:07:01 +0000
Message-ID: <12593.c174518164@nixpkgs.nixlore.dev>
In-Reply-To: <12593@nixpkgs.nixlore.dev>
References: <12593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12593#issuecomment-174518164
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchFromBitbucket` could also be used, it fixes the tarballs so the hash shouldn't change.
