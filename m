From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app: init at 0.4.0
Date: Wed, 10 Aug 2016 10:01:03 +0000
Message-ID: <17554.c238821488@nixpkgs.nixlore.dev>
In-Reply-To: <17554@nixpkgs.nixlore.dev>
References: <17554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17554#issuecomment-238821488
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KaiHa Are you on 16.03? We changed the way hashes are generated after 16.03, so all fetchgit hashes have changed. If the package doesn't need the git repo, `fetchFromGitHub` would be preferred as fetching the source is faster and the source takes less storage.
