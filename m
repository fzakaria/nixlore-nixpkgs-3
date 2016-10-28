From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Fri, 28 Oct 2016 10:47:33 +0000
Message-ID: <19833.c256891431@nixpkgs.nixlore.dev>
In-Reply-To: <19833@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#issuecomment-256891431
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh The tarball 0.4.9 which you are using in your proposed change is broken. According to this issue pyload/pyload#624 it is recommended to use https://github.com/pyload/pyload/archive/stable.zip

You cannot use a tarball that refers to the HEAD of a branch, since the contents changes whenever they commit something, and thus also the hash of the archive. You have to pick something that doesn't vary, like a specific commit, or a release/tag.
