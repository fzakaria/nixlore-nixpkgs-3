From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: substitute /bin/pwd with host pwd
Date: Thu, 04 Apr 2019 17:56:38 +0000
Message-ID: <58979.c480000312@nixpkgs.nixlore.dev>
In-Reply-To: <58979@nixpkgs.nixlore.dev>
References: <58979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58979#issuecomment-480000312
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This definitely looks like a good fix but I'm not 100% sure if it's safe to merge; maybe it had something to do with perl being a bootstrapping dependency? @edolstra introduced this quirk so perhaps he should take a look.
