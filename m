From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 16 Apr 2020 14:26:38 +0000
Message-ID: <84522.c614687312@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-614687312
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy keeping the config up-to-date with most recent security options is a boring chore and it's ideal to outsource it, but not using a third-party "hardened" patchset was a deliberate choice. I think it's a mistake to rely on something like this without serious backing.  I'd rather have a fresh kernel that misses a config than a stale kernel. The linked issue (to the new upstream) does not inspire too much confidence in me, TBH. Anyway, I don't have the ability to maintain the hardened stuff as actively as I'd like so I'm happy to defer to your judgement & general consensus on these matters.

As a general comment: I believe that close-to-zero cost hardening should be moved to generic configs  if at all possible instead of modifying the hardened profile to accommodate desktops/gaming/development. Anyway, I understand my perspective and priorities differ from many (most?) hardened profile users, so I guess it's only appropriate that someone else take a more active role in maintaining it.
