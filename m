From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.11 -> 1.99.13
Date: Wed, 14 Oct 2020 13:10:33 +0000
Message-ID: <84816.c708391688@nixpkgs.nixlore.dev>
In-Reply-To: <84816@nixpkgs.nixlore.dev>
References: <84816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84816#issuecomment-708391688
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar: Thanks again for the feedback. That seemed to have been the issue indeed. Switched to Qt5's `mkDerivation` and replaced `makeWrapper` with `qtWrapperArgs` instead.
