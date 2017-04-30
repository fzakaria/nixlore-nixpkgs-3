From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add service for glances
Date: Sun, 30 Apr 2017 20:11:34 +0000
Message-ID: <23266.c298253989@nixpkgs.nixlore.dev>
In-Reply-To: <23266@nixpkgs.nixlore.dev>
References: <23266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23266#issuecomment-298253989
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about glances, but if you think it makes sense to have a service, go ahead, implement it and maintain it. Just don't get too ambitious with all the options.

Also think about whether it makes sense or not to add optional dependencies to the `propagatedBuildInputs` of the `glances` application. Perhaps it makes more sense to add an environment where `glances` has access to those optional dependencies?
