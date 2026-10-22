From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Thu, 22 Oct 2026 09:01:14 +0000
Message-ID: <525430.c6336916491@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#issuecomment-6336916491
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022090114.OR3dkr3ImeGmVBUlmqT7l4W0h5zZnnLkumojykiIt8I@z>

The difference between 8c10098 and 86843cb is declaring an internal variable `_enabledTestsPath_Expanded` to be `local`.
Their build results are most likely equivalent.
