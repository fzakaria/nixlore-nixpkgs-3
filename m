From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] updating jetbrains channels; made unknown channel error non-fatal
Date: Fri, 15 Sep 2017 19:02:24 +0000
Message-ID: <29312.c329871973@nixpkgs.nixlore.dev>
In-Reply-To: <29312@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312#issuecomment-329871973
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `git-reset` to undo the commits and then add one commit per package update, with commit messages in the following style:

- clion: 2017.2.1 -> 2017.2.2
- gogland: 172.3757.46 -> 172.3968.45

The perl script update can be just one commit. And then just do git-push force.
This helps me with `git-cherry-pick`.
