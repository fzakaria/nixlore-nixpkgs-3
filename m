From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitos: init at 0.3.0
Date: Tue, 15 Dec 2026 20:57:33 +0000
Message-ID: <576743.c7749580315@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-7749580315
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215205733.oaXHpIuAL4H9WsuH-RhxMBjtOvWASdDTsyY01YAQGPA@z>

How should we proceed here?

The PR is at 0.3.0, the latest stable release, and CI is green. It has two approvals from earlier versions, one of them from @aciceri which maintains helix.

@teto suggested that the helix/mitos ecosystem should have its own maintainers with commit rights. I think thats a good idea. I willing to help by maintaining mitos.

That will probably take a while, so I would prefer not to block this PR on it. The open point here is the cost of the grammars: about 300, with only about 45 shared/pinned with helix. I would like to keep them, since mitos has no syntax highlighting without them and helix ships its grammars the same way.

@Prince213 @teto, would one of you be willing to merge it like this? If not, what would need to change?
