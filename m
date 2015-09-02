From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Revert jack2 to the v1.9.10 release
Date: Wed, 02 Sep 2015 23:53:17 +0000
Message-ID: <9470.c137275798@nixpkgs.nixlore.dev>
In-Reply-To: <9470@nixpkgs.nixlore.dev>
References: <9470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9470#issuecomment-137275798
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, the stable version is broken under gcc5 but can be fixed by using the git version which corrects their improper use of inline functions.
