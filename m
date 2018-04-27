From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentimestamps: 0.2.1 -> 0.3.0, opentimestamps-client: 0.5.1 -> 0.6.0
Date: Fri, 27 Apr 2018 19:02:17 +0000
Message-ID: <39599.c385064695@nixpkgs.nixlore.dev>
In-Reply-To: <39599@nixpkgs.nixlore.dev>
References: <39599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39599#issuecomment-385064695
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint.
There are so many python pkg definitions that explicitly define `name = "${pname}-${version}"` that I thought `pname` was just a convention when using `pypi`.
I could prepare a patch to remove all redunant `name` definitions. Would that be helpful?
