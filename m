From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstash: wrapProgram to provide jre at runtime
Date: Fri, 30 Sep 2016 10:43:33 +0000
Message-ID: <19096.c250714688@nixpkgs.nixlore.dev>
In-Reply-To: <19096@nixpkgs.nixlore.dev>
References: <19096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19096#issuecomment-250714688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is `rspec` shipped with logstash? There are also some binary precompiled libraries in `vendor/jruby/lib/jni`, which are not needed on every platform.
