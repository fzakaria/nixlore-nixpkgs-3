From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS versioning
Date: Wed, 24 Jan 2018 10:46:13 +0000
Message-ID: <34217.c360092096@nixpkgs.nixlore.dev>
In-Reply-To: <34217@nixpkgs.nixlore.dev>
References: <34217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34217#issuecomment-360092096
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Well we have two versions right now: 7.10 and 8.0. It's just that one of them goes by the name "HEAD" at the moment. I know that at least the `miso` community commonly uses the 7.10 version from `nixpkgs`, and the `reflex` community commonly uses the 8.0 version, so I do think there is value in maintaining other versions.

That said, it may not be valuable *enough* to warrant the ever-increasing maintenance costs. So I think we should maintain at least the ones that already work, plus 8.2. But in the future, we should *cease* to maintain any old version as soon as it becomes non-trivial to support that version.
