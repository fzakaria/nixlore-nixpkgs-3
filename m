From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle fails to run on 16.03
Date: Thu, 12 May 2016 00:57:10 +0000
Message-ID: <14596.c218632364@nixpkgs.nixlore.dev>
In-Reply-To: <14596@nixpkgs.nixlore.dev>
References: <14596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14596#issuecomment-218632364
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else having this problem on 16.03: try to rm your ~/.gradle directory. I had some old stuff in there which the Gradle wrapper was picking up.
