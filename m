From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rea: 7.1.0 -> 7.2.0
Date: Sun, 20 Dec 2026 14:56:49 +0000
Message-ID: <601512.c7888878375@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512#issuecomment-7888878375
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220145649.qjU5Ke2cz2ZbfdsSgq_OQGixFWJtx7XEI-nO2pAXYzc@z>

> > Not sure the `$skills` output is an established pattern
> 
> I think this splitting is for those who just want the skills output. but they can get them from the repo.

I mean it would probably be fine (preferable?) in `$out`, the `installAgentSkills` helper installs them under `$out/share/skills/`, that's what is becoming the new standard I believe
