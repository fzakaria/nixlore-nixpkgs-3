From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add installed tests
Date: Sun, 31 Jul 2022 23:05:26 +0000
Message-ID: <34987.c1200520284@nixpkgs.nixlore.dev>
In-Reply-To: <34987@nixpkgs.nixlore.dev>
References: <34987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34987#issuecomment-1200520284
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Took a while to get over the learning curve, but I think json-glib PR is inline with how others were done.

I noticed that graphene and json-glib tests execute very fast. I was wondering why a VM has to be spun up for them? Is it because we don't know how they modify their environment?
