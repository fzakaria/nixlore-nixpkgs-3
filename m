From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edbrowse: 3.7.4 -> 3.7.6
Date: Thu, 12 Dec 2019 18:41:49 +0000
Message-ID: <75087.c565132114@nixpkgs.nixlore.dev>
In-Reply-To: <75087@nixpkgs.nixlore.dev>
References: <75087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75087#issuecomment-565132114
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@equirosa just added a commit to update the hash of the source archive.
Without it, we were still building the v3.7.4 with the sources available from the cache and matching the give SHA256 hash.
