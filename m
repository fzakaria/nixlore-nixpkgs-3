From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab: 12.1.6 -> 12.2.0
Date: Fri, 23 Aug 2019 21:24:16 +0000
Message-ID: <67364.c524467041@nixpkgs.nixlore.dev>
In-Reply-To: <67364@nixpkgs.nixlore.dev>
References: <67364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67364#issuecomment-524467041
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting errors trying to build this due to the change to Ruby 2.6.  It seems that rubygems needs a patch to work: https://github.com/rubygems/rubygems/commit/f4061357d812e9033f07ae3f8f44c4e26839f1e5
