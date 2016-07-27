From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesos slave URI fetcher chokes on .tgz
Date: Wed, 27 Jul 2016 08:13:57 +0000
Message-ID: <16917.c235516991@nixpkgs.nixlore.dev>
In-Reply-To: <16917@nixpkgs.nixlore.dev>
References: <16917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16917#issuecomment-235516991
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moretea try this https://github.com/NixOS/nixpkgs/pull/17294

it should fix shell command paths in https://github.com/apache/mesos/blob/0.28.0/3rdparty/libprocess/3rdparty/stout/include/stout/os/posix/shell.hpp#L109
