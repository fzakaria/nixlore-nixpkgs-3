From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Wrap with GAppsHook
Date: Sat, 18 Aug 2018 13:53:46 +0000
Message-ID: <45289.r147431540@nixpkgs.nixlore.dev>
In-Reply-To: <45289@nixpkgs.nixlore.dev>
References: <45289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45289#pullrequestreview-147431540
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, `wrapGAppsHook` would go to `nativeBuildInputs` but electron packages are ugly abominations so it probably does not matter.
