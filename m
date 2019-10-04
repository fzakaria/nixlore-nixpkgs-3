From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.22 -> 7.2.23, 7.3.9 -> 7.3.10
Date: Fri, 04 Oct 2019 22:10:25 +0000
Message-ID: <70370.c538576229@nixpkgs.nixlore.dev>
In-Reply-To: <70370@nixpkgs.nixlore.dev>
References: <70370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70370#issuecomment-538576229
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the problem isn't related to php, but to libcouchbase (which is used by phpPackages.couchbase). I'd try to fix the libcouchbase issue tomorrow, but it's perfectly fine if someone merges this before :)
