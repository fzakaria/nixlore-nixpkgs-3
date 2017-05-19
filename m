From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] munin: add version 2.999.3 and reworked service
Date: Fri, 19 May 2017 14:24:16 +0000
Message-ID: <20006.c302716820@nixpkgs.nixlore.dev>
In-Reply-To: <20006@nixpkgs.nixlore.dev>
References: <20006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20006#issuecomment-302716820
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst as discussed on IRC i would be interested in pooling resources with you in order to get this PR done.

On the matter of renaming 'munin-cron' to 'munin':
I would prefer 'munin-master' (see [1]) as it refers to the architectural component (see [2]).

From my "user"-perspective (i just read up on munin and setup the nixos-service during two days):
The missing reference to 'munin-master' kept confusing me, because it was the "reference" given to me by the munin documentation.
IMHO providing that point of reference increases the value of munins documentation and the nixos-integration.

Just my 2cents.

[1] https://guide.munin-monitoring.org/en/latest/master/
[2] https://guide.munin-monitoring.org/en/latest/architecture/index.html#architecture-index
