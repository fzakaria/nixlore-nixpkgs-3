From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 12.2.7 -> 14.2.1
Date: Tue, 03 Sep 2019 13:53:54 +0000
Message-ID: <65470.c527468695@nixpkgs.nixlore.dev>
In-Reply-To: <65470@nixpkgs.nixlore.dev>
References: <65470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65470#issuecomment-527468695
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok @srhb. Rebased with master again, conflicts fixed. Squashed from 20 down to 11 commits. Have a look at the latest 3 commits on the branch, those are the fixes for the newest issues.

I believe the decision to remove kinetic is correct, since the project seems to be abandoned by Seagate anyway. I wrote on the ceph mailing list yesterday trying to get a current status of kinetic support in ceph - still waiting for a response on that one.

Still Ceph doesn't build, because of cherrypy now. Feel free to cherrypick (no pun intended) this: https://github.com/NixOS/nixpkgs/pull/68001 for testing.
