From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent3: init at 3.0.1
Date: Fri, 27 Apr 2018 08:16:13 +0000
Message-ID: <39471.c384899664@nixpkgs.nixlore.dev>
In-Reply-To: <39471@nixpkgs.nixlore.dev>
References: <39471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39471#issuecomment-384899664
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `mkBuildkiteAgent` is a good pattern for packages like linux where there are ≥ 3 versions which need to be supported, or packages with sources from different repos.

I'm hoping that `buildkite-agent2` can be dropped fairly soon once it's known that version 3 functions properly.
