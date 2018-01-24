From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Wed, 24 Jan 2018 02:39:50 +0000
Message-ID: <34198.c360002125@nixpkgs.nixlore.dev>
In-Reply-To: <34198@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#issuecomment-360002125
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, believe all issues have been addressed!

Added `depsBuildBuild` to lsof since otherwise $CC_FOR_BUILD doesn't work :).
