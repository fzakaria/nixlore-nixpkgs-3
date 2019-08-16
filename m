From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Fri, 16 Aug 2019 17:33:43 +0000
Message-ID: <66725.c522090100@nixpkgs.nixlore.dev>
In-Reply-To: <66725@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#issuecomment-522090100
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems alright, but it may take a while for this fix to go through staging (and might miss the release-19.09 cutoff). It would be good if we can get a fix for https://github.com/NixOS/nixpkgs/issues/65564 that avoids mass rebuilds, perhaps just inlining "isELFExec" in wrap-qt-apps-hook.sh would work?
