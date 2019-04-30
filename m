From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add common packages to Nixpkgs
Date: Tue, 30 Apr 2019 16:11:55 +0000
Message-ID: <60005.c488015178@nixpkgs.nixlore.dev>
In-Reply-To: <60005@nixpkgs.nixlore.dev>
References: <60005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60005#issuecomment-488015178
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, the Nixpkgs mission statement should be:

> to package the latest, stable version of all of the world’s open source software with a living maintainer

Everything else requires some consensus that it is generally useful. Valid exceptions include:

  - Popular closed-source applications without a good alternative.

  - Older software that is required as a dependency of other packages.

  - Unstable versions of software

    - commonly used and packaged by other package sets.

    - where no stable version exists.

    - where the stable version is over 18 months old.

    - that is depended on by another package and no stable version
      will work.

I've outlined this in the doc here:

https://gist.github.com/matthewbauer/f8e36468b0dd84caff6a0d3ce3fd2b85
