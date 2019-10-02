From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cawbird: init at 1.0.1, replace corebird
Date: Wed, 02 Oct 2019 19:09:42 +0000
Message-ID: <70168.c537637045@nixpkgs.nixlore.dev>
In-Reply-To: <70168@nixpkgs.nixlore.dev>
References: <70168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70168#issuecomment-537637045
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case I guess that it's fine to use `cawbird` as upstream chose to use a different name. 

Regarding corebird: as it seems to be/get EOLed I'd vote for dropping the package entirely and add a note in the release notes (we could also do `corebird = throw "use cawbird instread";` for some time before dropping the attribute).
