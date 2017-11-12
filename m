From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: Fix php pcre by using external lib
Date: Sun, 12 Nov 2017 07:07:15 +0000
Message-ID: <31526.c343717962@nixpkgs.nixlore.dev>
In-Reply-To: <31526@nixpkgs.nixlore.dev>
References: <31526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31526#issuecomment-343717962
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat is the only one who has voiced their opinion so far, preferring using the external pcre library (which I'm leaning towards as well.)

I've added a NixOS test that blocks the channel advancement (I think?) that ensures similar issues don't arise again without us noticing. I could use a review on this, since I'm new to messing with the release files. :)
