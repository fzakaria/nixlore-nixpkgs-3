From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hruby by adding ruby_2_1 dependency
Date: Mon, 20 Apr 2015 06:00:38 +0000
Message-ID: <7442.c94364755@nixpkgs.nixlore.dev>
In-Reply-To: <7442@nixpkgs.nixlore.dev>
References: <7442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7442#issuecomment-94364755
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks. I have learned a lot from your fix ;-)

The tests are actually failing because it does not find a [test ruby file](https://github.com/bartavelle/hruby/blob/master/test/test.rb) ?

Do you know how to fix this ? Add it as an extra files in cabal would do the job ?
