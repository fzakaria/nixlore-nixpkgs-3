From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP KDE5: fix breakage due to set -u changes
Date: Wed, 20 Nov 2019 01:09:29 +0000
Message-ID: <73756.r319455731@nixpkgs.nixlore.dev>
In-Reply-To: <73756@nixpkgs.nixlore.dev>
References: <73756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73756#pullrequestreview-319455731
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. FWIW I've been trying to do `${foo-}` rather than `${foo:-}` as they are the same (only matters when something is right of the `-`), and I decided the latter is more complex for the same job.
