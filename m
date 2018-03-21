From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang: Build error caused by unrelated changes to `buildRubyGem`
Date: Wed, 21 Mar 2018 16:17:40 +0000
Message-ID: <36853.c375001982@nixpkgs.nixlore.dev>
In-Reply-To: <36853@nixpkgs.nixlore.dev>
References: <36853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36853#issuecomment-375001982
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit more info, but still investigating:

* While testing something else, I think I ended up spuriously rebuilding erlang which fixed the build.  This would be rather interesting if this is true and diffoscope/logs hopefully show what's going on.
* Hydra history for this job is curious:
  * https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rebar3.x86_64-linux/all
  * Latest build (fail): https://hydra.nixos.org/build/71527138
