From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add checkPhase for pipenv
Date: Wed, 13 Nov 2019 15:37:45 +0000
Message-ID: <73349.r316337476@nixpkgs.nixlore.dev>
In-Reply-To: <73349@nixpkgs.nixlore.dev>
References: <73349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73349#pullrequestreview-316337476
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Where will this test install to? We do not want it to create any additional content in `$out`.
