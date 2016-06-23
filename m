From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: Allow guile extension language as an optional feature
Date: Thu, 23 Jun 2016 16:41:40 +0000
Message-ID: <16448.c228109358@nixpkgs.nixlore.dev>
In-Reply-To: <16448@nixpkgs.nixlore.dev>
References: <16448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16448#issuecomment-228109358
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit of a laugh that the bot identified me as a reviewer, but the change looks good to me.

As far as defaulting to 4.2, I only know what was discussed in #15637.  Apparently it would be best to pull-request that change against `staging`~~, but `staging` doesn't include 4.2 yet~~.  I don't know the process around mass rebuilds.  Is it documented somewhere?

e: whoops, I was checking the wrong remote
