From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update pkgs
Date: Wed, 04 Jan 2017 15:29:56 +0000
Message-ID: <21615.c270398558@nixpkgs.nixlore.dev>
In-Reply-To: <21615@nixpkgs.nixlore.dev>
References: <21615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21615#issuecomment-270398558
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excluded:

* sqlitebrowser
* khard
* hstr

All other packages build on my testing machine. So I'm ready to merge now.

I had to introduce a new package in this set to be able to update "rtv" - hope that's okay for you!
