From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: init
Date: Thu, 18 Feb 2016 18:33:10 +0000
Message-ID: <13100.c185850453@nixpkgs.nixlore.dev>
In-Reply-To: <13100@nixpkgs.nixlore.dev>
References: <13100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13100#issuecomment-185850453
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a huge fan of this in the current form. Not a lot of people test PRs on multiple platforms, and that's why you have CI anyway. I also don't want to build half of nixpkgs myself when I update a library, that's, again, what CI is for. Fixed issues belong in the commit messages.

What exactly is the goal of this template?
