From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mates: init at 0.1.0
Date: Fri, 30 Oct 2015 16:54:39 +0000
Message-ID: <10661.c152585416@nixpkgs.nixlore.dev>
In-Reply-To: <10661@nixpkgs.nixlore.dev>
References: <10661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10661#issuecomment-152585416
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the build fails you can fix the hash and try building it again.
However, that is not a long-term solution. As a more long-term solution I would recommend contacting the upstream developers to try and see if they could upload the git dependency into crates.io, so that there aren't any git dependencies in `Cargo.toml`.
Also, if time allows, I will try and further debug this issue to see what's causing the non-deterministic git repositories, so as to try and avoid these type of problems in the future.
