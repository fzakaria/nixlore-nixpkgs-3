From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update tribler
Date: Sun, 21 Dec 2014 14:28:26 +0000
Message-ID: <5418.c67772014@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418#issuecomment-67772014
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably haven't tried your last update, because it fails as travis says. fetchgit does not support tags or branches, only revisions in the `rev` attribute.
