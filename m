From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchMavenArtifact: init
Date: Sun, 10 Jul 2016 05:31:52 +0000
Message-ID: <16825.c231571791@nixpkgs.nixlore.dev>
In-Reply-To: <16825@nixpkgs.nixlore.dev>
References: <16825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16825#issuecomment-231571791
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit dropping the `repo` parameter, as its interaction with the `repos` parameter was buggy and not easy to reason about. Having just `repos` is clearer.

Thanks to @rasendubi for the feedback about this.
