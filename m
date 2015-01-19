From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't overspecify the julia version
Date: Mon, 19 Jan 2015 06:50:55 +0000
Message-ID: <5842.c70452563@nixpkgs.nixlore.dev>
In-Reply-To: <5842@nixpkgs.nixlore.dev>
References: <5842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5842#issuecomment-70452563
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly do you mean by the build system not changing between patchlevel releases?  For instance, there was recently a migration to using libgit2 which introduced a dependency on cmake, but this was only done on master (which will become the 0.4 branch).  In general the release-0.3 branch is for bug fixes only, not new features.
