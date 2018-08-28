From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 28 Aug 2018 20:40:38 +0000
Message-ID: <45717.c416732901@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-416732901
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg So straight remove? You've asked that top-level `{build,host,target}Platform` go away. (Though I cannot find it now.)

@LnL7 it should indeed be `hostPlatform`. `targetPlatform` for "source" would just be used for pre-built standard libraries for a cross compiler.
