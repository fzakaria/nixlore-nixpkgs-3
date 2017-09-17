From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: fix tests and impurity
Date: Sun, 17 Sep 2017 12:23:23 +0000
Message-ID: <29489.c330040131@nixpkgs.nixlore.dev>
In-Reply-To: <29489@nixpkgs.nixlore.dev>
References: <29489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29489#issuecomment-330040131
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#29173 now includes this and could be merged instead. (The difference is that this pull request rebuilds just a few packages that depend on `go`, whereas #29173 rebuilds 240 packages that depend on `go` or `buildGoPackage`.)
