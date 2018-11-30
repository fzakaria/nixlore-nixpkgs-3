From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-version: use version_ instead of version
Date: Fri, 30 Nov 2018 17:19:19 +0000
Message-ID: <50364.c443274883@nixpkgs.nixlore.dev>
In-Reply-To: <50364@nixpkgs.nixlore.dev>
References: <50364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50364#issuecomment-443274883
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree here with @matthewbauer. I like it that `name` is automatically composed of `pname` and `version`, but throwing an exception goes too far. As is seen here, `version` is a perfectly fine parameter and there are cases where one doesn't want to include the version in the name and so just pass in `name`. In my opinion one should have the freedom to do that and so I would like to see the exception part being removed.

Maybe a nice middle ground would be to trace a warning message, but allow it?
