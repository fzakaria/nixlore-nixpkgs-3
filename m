From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Updating android sdk and related tools to version 26.
Date: Wed, 28 Feb 2018 10:02:09 +0000
Message-ID: <36112.c369188936@nixpkgs.nixlore.dev>
In-Reply-To: <36112@nixpkgs.nixlore.dev>
References: <36112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36112#issuecomment-369188936
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm great initiative. I'm however have also started some attempts to package this new SDK concurrently, but I haven't published anything about it yet.

Furthermore, there is something else you need to take into account -- the newer Android SDK's license has changed and mandates people to accept an EULA. This means that in Nixpkgs, we must prevent the SDK from being downloaded automatically because this violates the terms and conditions.
