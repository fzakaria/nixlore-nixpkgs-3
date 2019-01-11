From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: document ways of obtaining source hashes
Date: Fri, 11 Jan 2019 10:58:15 +0000
Message-ID: <53785.c453481164@nixpkgs.nixlore.dev>
In-Reply-To: <53785@nixpkgs.nixlore.dev>
References: <53785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53785#issuecomment-453481164
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, does git verify correctness of revision hashes by default? Does `fetchgit` enable/disable this? Fetching a known-good commit hash with no certificate validation might be or not be safe, and in both cases it could be useful to mention.
