From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convention for unstable package naming
Date: Thu, 25 May 2017 23:26:37 +0000
Message-ID: <26108.c304151023@nixpkgs.nixlore.dev>
In-Reply-To: <26108@nixpkgs.nixlore.dev>
References: <26108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26108#issuecomment-304151023
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the short commit hashes have no order so updates with `nix-env -u` wouldn't work in some cases for two different pre versions. You would need to have a counter, for instance a commit counter like in `git describe` relative to a tag.
