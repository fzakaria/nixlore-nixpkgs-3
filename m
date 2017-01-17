From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Tue, 17 Jan 2017 05:17:40 +0000
Message-ID: <9250.c273024845@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-273024845
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused about the features this pull request provides. I thought that it brought to the user level the declarative API that was formerly only available on the system level, so that packages can be specified in a config file and nix will download them, build them, and make them all available. In that sense it replaces the imperative `nix-env`. Is that all correct?

But it also seems like this pull request adds utilities for managing dotfiles; why does that go with the feature I described above? Could they be two pull requests, or are the fundamentally related somehow? Are there other features other than that "main" one, and how are they related two that main feature such that they couldn't be split into separate pull requests?
