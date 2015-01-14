From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount suid wrapper not in PATH in builds
Date: Wed, 14 Jan 2015 09:03:05 +0000
Message-ID: <5654.c69887202@nixpkgs.nixlore.dev>
In-Reply-To: <5654@nixpkgs.nixlore.dev>
References: <5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5654#issuecomment-69887202
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is more of a linux issue. If user x has mounted a filesystem she should be able to umount without the need of suid. Anyway, apart that, that list of suid-safe programs makes things very hard from a trusting perspective. The problems are: where to define such a list and who defines such a list, and who takes care of ensuring every new version of that suid program is safe. Etc. etc.
