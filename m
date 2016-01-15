From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: init at 0.12.0
Date: Fri, 15 Jan 2016 13:02:39 +0000
Message-ID: <12301.c171954265@nixpkgs.nixlore.dev>
In-Reply-To: <12301@nixpkgs.nixlore.dev>
References: <12301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12301#issuecomment-171954265
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I updated twisted separately as suggested. Major bump, so that makes sense.

For simplejson, I went through the changelog and I don't see how any of the changes could break existing applications. They are either new API additions or bugfixes to edge-cases. Is it really okay to create a new package for a minor version bump ?

I also rebased branch on current master, the ids changed again.
