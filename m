From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse service: add missing `$`
Date: Wed, 30 Nov 2016 06:35:27 +0000
Message-ID: <20801.c263795279@nixpkgs.nixlore.dev>
In-Reply-To: <20801@nixpkgs.nixlore.dev>
References: <20801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20801#issuecomment-263795279
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not possible in this case since the master branch has had a major version bump since the 16.09 release. The version bump also involved a refactoring of the service which also fixed this issue. That is why the PR is directly against 16.09.
