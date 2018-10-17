From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Poezio bump
Date: Wed, 17 Oct 2018 07:58:52 +0000
Message-ID: <48545.c430528883@nixpkgs.nixlore.dev>
In-Reply-To: <48545@nixpkgs.nixlore.dev>
References: <48545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48545#issuecomment-430528883
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh only slixmpp and poezio are affected, and poezio is the only thing that depends on slixmpp. I've just moved them out, so this shouldn't cause much in the way of rebuilds, so I think master is still the appropriate target.
