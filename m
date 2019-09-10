From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run pennywise
Date: Tue, 10 Sep 2019 02:51:25 +0000
Message-ID: <68267.c529746247@nixpkgs.nixlore.dev>
In-Reply-To: <68267@nixpkgs.nixlore.dev>
References: <68267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68267#issuecomment-529746247
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to missing `at-spi2-core` dependency. I also encountered some AppImage applications which require `at-spi2-core`.

Should we add `at-spi2-core` to `appimageTools.defaultFhsEnvArgs.multiPkgs`?

cc @tilpner
