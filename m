From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgit2: 0.25.1 -> 0.26.0
Date: Thu, 02 Nov 2017 14:14:27 +0000
Message-ID: <31119.r73800710@nixpkgs.nixlore.dev>
In-Reply-To: <31119@nixpkgs.nixlore.dev>
References: <31119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31119#pullrequestreview-73800710
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

v0.26.0 has a [breaking change](https://github.com/libgit2/libgit2/releases/tag/v0.26.0) that requires `gnome3.libgit2-glib` to be updated too, or it fails to build.
