From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmd: init at 0.0.0
Date: Fri, 30 Dec 2016 14:29:30 +0000
Message-ID: <21503.c269777609@nixpkgs.nixlore.dev>
In-Reply-To: <21503@nixpkgs.nixlore.dev>
References: <21503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21503#issuecomment-269777609
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it feasible to use the release tarball(s) https://archive.hadrons.org/software/libmd/?

@joachifm Yes, that should be possible, however I thought using the Git repository would be better since it allows users of this Package to specify a specific commit instead of a single release and the release from the archive could (should not but if I remember correctly some projects do such things) change. But ofc that's just my personal opinion which could be wrong - is there some sort of ranking available anywhere? Imho it would be a good idea to better document this in the [manual](https://nixos.org/nixpkgs/manual/#sec-sources).
