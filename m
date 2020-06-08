From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional meta-information conventions
Date: Mon, 08 Jun 2020 12:43:08 +0000
Message-ID: <57833.c640579081@nixpkgs.nixlore.dev>
In-Reply-To: <57833@nixpkgs.nixlore.dev>
References: <57833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57833#issuecomment-640579081
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This goes back to another idea I've floated a couple of times: Extending the `maintainers` field to include support levels. This could reach from "I wrote this, use this, test this and will immediately respond to issues" to "I want to be notified of changes".

That could then also be used to segregate nixpkgs into "core" (everything with sufficient maintainer commitment) and "rest" ("AUR") without actually splitting up the repo. People might be more willing to add themselves to the maintainers list when the commitment is clearly defined.
