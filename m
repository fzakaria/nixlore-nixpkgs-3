From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `gd` build on Darwin
Date: Fri, 10 Jun 2016 23:58:04 +0000
Message-ID: <16119.c225322366@nixpkgs.nixlore.dev>
In-Reply-To: <16119@nixpkgs.nixlore.dev>
References: <16119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16119#issuecomment-225322366
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The delta between the commit you're using and the release contains only two innocent looking patches. I'm tempted to suggest that you simply remove the conditionals here: bump to a 2.2 pre-release (at the commit you're using for darwin) and always do autoreconfHook. I don't have a strong preference either way, though, whatever works (though this patch is a bit ugly, I guess that can be justified by it being a temporary fix ...)
EDIT: the delta actually contains three patches ...
