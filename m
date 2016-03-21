From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rake: init at 11.1.1
Date: Mon, 21 Mar 2016 14:56:23 +0000
Message-ID: <13998.c199325333@nixpkgs.nixlore.dev>
In-Reply-To: <13998@nixpkgs.nixlore.dev>
References: <13998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13998#issuecomment-199325333
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master is the preferred branch. staging is for non-breaking changes that cause large rebuilds, it exists mainly to let the build farm "catch up" and so minmize disruption for people running the unstable version.

A change like this wouldn't ordinarily be integrated into a release branch, they typically only see bug and security fixes once the release has been finalized. If there is a specific reason you think it should be integrated into a release branch, there's no harm in requesting it, of course.

Please re-open the PR against master.
