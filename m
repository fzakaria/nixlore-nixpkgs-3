From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 66: gvfs-1.38.2: 1 advisory
Date: Wed, 24 Apr 2019 04:17:35 +0000
Message-ID: <60104.c486061312@nixpkgs.nixlore.dev>
In-Reply-To: <60104@nixpkgs.nixlore.dev>
References: <60104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60104#issuecomment-486061312
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the fix is
[`admin: Prevent access if any authentication agent isn't available`](https://gitlab.gnome.org/GNOME/gvfs/merge_requests/31)


and it says this CVE was fixed in the `1.38.2` [NEWS](https://gitlab.gnome.org/GNOME/gvfs/commit/4f1b41fae2fe26bec696895d1e6aebd5cd32cfe4)

Closing as a false positive
