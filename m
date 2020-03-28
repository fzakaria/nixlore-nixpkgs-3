From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hash-Mismatch for wofi
Date: Sat, 28 Mar 2020 22:39:31 +0000
Message-ID: <83627.c605529003@nixpkgs.nixlore.dev>
In-Reply-To: <83627@nixpkgs.nixlore.dev>
References: <83627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83627#issuecomment-605529003
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file /nix/store/09zwrqy73k1dfwpprmp9w78hx45pq5wj-1cbddafac3806afb203940c029e78ce8390d8f49 misses the first line (`diff -r 309db3c88c9f src/wofi.c
`) but apart from that is the same.
