From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Camlp5: update to 6.12; hol-light: update to r199
Date: Wed, 01 Oct 2014 01:55:26 +0000
Message-ID: <4342.c57409395@nixpkgs.nixlore.dev>
In-Reply-To: <4342@nixpkgs.nixlore.dev>
References: <4342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4342#issuecomment-57409395
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I’ve noticed that container is broken. They broke it upstream! The
source tarball changed (some time stamps have been updated) so the hash
no longer holds.

Is there a usual way to deal with software without a stable source?
i.e., I cannot easily guess what will be the hash tomorrow.
