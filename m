From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding `xcodebuild` to stdenv on Darwin?
Date: Wed, 15 Jan 2014 00:15:12 +0000
Message-ID: <1183.c32322559@nixpkgs.nixlore.dev>
In-Reply-To: <1183@nixpkgs.nixlore.dev>
References: <1183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1183#issuecomment-32322559
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original ghc build problem (#1157)  could be workarounded without modifying stdenv with xcodebuild since xcodebuild is just for detecting the darwin system.
