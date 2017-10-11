From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: 0.1.1 -> 0.1.2-pre
Date: Wed, 11 Oct 2017 20:58:09 +0000
Message-ID: <30306.c335946259@nixpkgs.nixlore.dev>
In-Reply-To: <30306@nixpkgs.nixlore.dev>
References: <30306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30306#issuecomment-335946259
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah that's definitely an issue.

One thing to try is changing 'nix.nixpkgs' to MacOSX for ```file_cmds```. I don't think that would cause any issues (besides potentially conflicting with an existing MacOS SDK).

I'll bet we can get network_cmds and adv_cmds working too with some extra libraries (I thought they had worked in the past but that was just locally).
