From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Bump most apple-source-releases to macOS 10.14.1
Date: Wed, 01 May 2019 18:08:18 +0000
Message-ID: <60439.c488362720@nixpkgs.nixlore.dev>
In-Reply-To: <60439@nixpkgs.nixlore.dev>
References: <60439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60439#issuecomment-488362720
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for working on this! Some things are okay to update, like command line tools, but other things are important to leave older, like libdispatch or Libsystem. We want to support older macOS systems and that means using the older headers.

There are some major changes to this that are included in https://github.com/NixOS/nixpkgs/pull/56744 and now in staging-next. It might be a good idea to base off of those.
