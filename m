From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix documentation of default option priority
Date: Sat, 18 Aug 2018 18:04:02 +0000
Message-ID: <45130.c414076094@nixpkgs.nixlore.dev>
In-Reply-To: <45130@nixpkgs.nixlore.dev>
References: <45130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45130#issuecomment-414076094
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now I see what is meant by that sentence. I think the priority of a user configuration should be documented as well, though, as it is non-obvious even when looking through the code, because it is not in the same part of the file as the `mkOverride` functions. I'll try to come up with something that clarifies the different types of defaults.
