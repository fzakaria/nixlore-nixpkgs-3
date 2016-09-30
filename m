From: "cessationoftime" <cessationoftime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstash: wrapProgram to provide jre at runtime
Date: Fri, 30 Sep 2016 12:33:39 +0000
Message-ID: <19096.c250733063@nixpkgs.nixlore.dev>
In-Reply-To: <19096@nixpkgs.nixlore.dev>
References: <19096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19096#issuecomment-250733063
X-GitHub-Login: cessationoftime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They probably just ship anything you might need.  Apparently people use rspec to test Logstash configurations to make sure they do not break anything before deploying a config change 

I don't know anything about ruby or jruby so I don't think I will be fixing rspec myself, at least not at this time.  I don't even know logstash yet, I'm just trying to get it up and running so I can learn it.
