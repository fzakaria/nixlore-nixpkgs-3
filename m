From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia-extractor: init at 2.1_beta2
Date: Mon, 18 Nov 2019 04:12:02 +0000
Message-ID: <73589.r318090125@nixpkgs.nixlore.dev>
In-Reply-To: <73589@nixpkgs.nixlore.dev>
References: <73589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73589#pullrequestreview-318090125
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm pretty sure the structure of these nix expressions will fool nixpkgs-update into thinking it can update it, but it will do a bad job, like only update one architecture. It looks like this project is not updated frequently, so I doubt it will be much of an issue though.
