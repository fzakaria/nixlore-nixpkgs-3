From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Deprecate top-level `{build,host,target}Platform`
Date: Thu, 06 Sep 2018 11:51:53 +0000
Message-ID: <46059.c419065470@nixpkgs.nixlore.dev>
In-Reply-To: <46059@nixpkgs.nixlore.dev>
References: <46059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46059#issuecomment-419065470
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crickets. I'll presume @dezgeg agrees with the spirit of these deprecations (i.e. `stdenv.*Platform` is better than `*Platform`, if not the actual emission of warnings. 

Unlike the other ones, I created this interface, so I feel comfortable deprecating this myself. @edolstra mentioned cross compilation still being experimental in https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418876404. Well, I no longer wish for these top-level to be a "condoned" part of the experiment. (I will not remove them for 18.09, however.)
