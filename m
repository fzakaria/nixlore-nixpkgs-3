From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rea: 7.1.0 -> 7.2.0
Date: Sun, 20 Dec 2026 14:42:39 +0000
Message-ID: <601512.c7888664790@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512#issuecomment-7888664790
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220144239.49naKEd3Gsx92mH_mvc76HTGsGFQZ4ErDCof-8Z8vco@z>

Not sure the `$skills` output is an established pattern, but I think the standardization would be using the `installAgentSkills` helper. I would take example on #574658 which was a little more complete than what got merged in master (e.g. `installShellFiles`, missing Frida binaries error, in addition to `installAgentSkills`)
