From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.10.6 -> 0.11
Date: Mon, 13 Jan 2020 09:20:00 +0000
Message-ID: <77483.c573571842@nixpkgs.nixlore.dev>
In-Reply-To: <77483@nixpkgs.nixlore.dev>
References: <77483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77483#issuecomment-573571842
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using a shallow clone and adding git as a build dep lets the build set tag/version and commit itself.
