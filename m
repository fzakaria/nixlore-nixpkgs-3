From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added K Framework
Date: Thu, 10 Nov 2016 15:26:36 +0000
Message-ID: <7419.c259718841@nixpkgs.nixlore.dev>
In-Reply-To: <7419@nixpkgs.nixlore.dev>
References: <7419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7419#issuecomment-259718841
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping? I think your referenced issue has been fixed upstream since the "multiple modules" bit was merged in a few months ago.

Unfortunately I'm currently getting an error that seems to be due to lack of "sha1" files for various resources, but I've never used maven before so I'm not sure if there's a good way around that or not :).

Anyway :+1: there definitely should be a k-framework Nix package! :)

I've had some success (I think) packaging up 4.0.0 from a release tarball but a)it'd be better to "build" it ourselves I think, and b)my use actually requires a newer version from git.

Anyway, if you don't mind looking into this again that'd be great, let me know if there's anything I can do to help or test!
