From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.3.18 -> 10.3.20
Date: Tue, 12 Nov 2019 18:04:56 +0000
Message-ID: <73267.r315734115@nixpkgs.nixlore.dev>
In-Reply-To: <73267@nixpkgs.nixlore.dev>
References: <73267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73267#pullrequestreview-315734115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove the darwin optional patch to potentially fix the darwin build. It's failing because the patch was already "successfully" applied (i.e. that commit is now in the source)
