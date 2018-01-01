From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update a bunch (148+) of homepages (permanent redirect problems as found by repology)
Date: Mon, 01 Jan 2018 15:09:13 +0000
Message-ID: <33263.c354657981@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263#issuecomment-354657981
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `hackage-packages` file has been [blacklisted](https://github.com/samueldr/repology-autofixer/commit/4ba911f9b6aea9249099acc04bb62b831ea63c0b). I pushed the result of a new run of the tool (explaining the two screen-fulls of commits).

Just to verify, `dotnet-packages` and `python-packages` are fine to change, right? (There is no comment on those files.)

Are there other auto-generated files that such a tool would need to steer away from?
