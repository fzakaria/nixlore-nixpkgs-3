From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sun, 29 Nov 2015 15:45:37 +0000
Message-ID: <7701.c160423484@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-160423484
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat can we also rename `propagatedOutputs` to `propagatedBuildOutputs` ? As they only occur within the context of `buildInputs`.

Btw if you don't have better ideas I'd like to push the change above, because that makes it possible for people to actually test this branch.
