From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 22:04:32 +0000
Message-ID: <50851.c440445908@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440445908
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is ccache needed for the build, or useful for non-sandbox building? If the latter then it should be removed before merging.

Also, I think this should have `enableParallelBuilding = true;` in it-- unless the choice to not do so was intentional?  Helps it not take forever :grin:
