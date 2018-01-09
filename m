From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Force `doCheck` to be false when we are cross compiling
Date: Tue, 09 Jan 2018 20:52:46 +0000
Message-ID: <33603.c356410496@nixpkgs.nixlore.dev>
In-Reply-To: <33603@nixpkgs.nixlore.dev>
References: <33603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33603#issuecomment-356410496
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, should this be comparing buildPlatform instead of targetPlatform?
