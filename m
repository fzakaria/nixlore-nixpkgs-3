From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Wed, 16 May 2018 18:25:34 +0000
Message-ID: <40393.c389618798@nixpkgs.nixlore.dev>
In-Reply-To: <40393@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#issuecomment-389618798
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Yes, the `targetPrefix` thing was fixed in the second commit. I'll squash the first one away.

With the generic-builder stuff gone, this PR is pretty small. I don't really see anything particularly gross.
