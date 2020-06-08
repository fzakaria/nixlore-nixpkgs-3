From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitit is broken
Date: Mon, 08 Jun 2020 11:16:03 +0000
Message-ID: <32377.c640539589@nixpkgs.nixlore.dev>
In-Reply-To: <32377@nixpkgs.nixlore.dev>
References: <32377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32377#issuecomment-640539589
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does. Can we link these videos into the Haskell section of the nixpkgs manual?

I already looked into the yaml file, but I missed that it’s in the `brokenPackages` section (I skipped too fast upwards).

Here’s the PR which makes it into a first-class package: https://github.com/NixOS/nixpkgs/pull/89795
