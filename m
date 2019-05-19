From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.3.2 -> 0.99.4
Date: Sun, 19 May 2019 23:47:38 +0000
Message-ID: <61721.c493802582@nixpkgs.nixlore.dev>
In-Reply-To: <61721@nixpkgs.nixlore.dev>
References: <61721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61721#issuecomment-493802582
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

@GrahamcOfBorg build nixosTests.matrix-synapse

About the backport to 19.03, I'm not sure we should actually continue backporting all the updates. Now that the matrix protocol has stabilized, I'm starting to think we should backport only on security fixes (ideally only security fixes, but it requires more time…), like we do for other packages, as we no longer have the “synapse will just break if not updated” deadline. (disclaimer: I haven't checked the Changelog yet for security fixes, but there was nothing obvious)

cc @Ralith @roblabla @pacien for your opinion on this matter.
