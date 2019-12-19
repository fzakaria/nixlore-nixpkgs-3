From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Thu, 19 Dec 2019 20:17:31 +0000
Message-ID: <75799.c567646766@nixpkgs.nixlore.dev>
In-Reply-To: <75799@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#issuecomment-567646766
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am of opinon of either merging or disabling darwin, what do you think ?

I've "fixed" (by disabling the Perl bindings) highlight on Darwin, since
it worked there before.

As for p-i itself, I can't easily figure out what's going on there
without access to a Darwin machine, and I don't think we should block on
that, so I think this is ready to merge.
