From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby.dev
Date: Tue, 01 Mar 2016 20:18:01 +0000
Message-ID: <13601.c190884509@nixpkgs.nixlore.dev>
In-Reply-To: <13601@nixpkgs.nixlore.dev>
References: <13601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13601#issuecomment-190884509
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to confirm that the `$GEM_PATH` is being set such that the given `rubygems` is included therein. I suppose the Rubygems included with Ruby should do some sort of bootstraping so that the newer version on `$GEM_PATH` is used... but that's just speculation on my part. I don't actually know Rubygems is supposed to work in this scenario.
