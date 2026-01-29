From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit popup appears after adjusting brightness in xfce
Date: Thu, 29 Jan 2026 15:14:40 +0000
Message-ID: <77485.c3818328159@nixpkgs.nixlore.dev>
In-Reply-To: <77485@nixpkgs.nixlore.dev>
References: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485#issuecomment-3818328159
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reproduced here. From my testing the regression comes from the [2026-01-12 staging-next merge](https://github.com/NixOS/nixpkgs/pull/479279), which notably contains a [polkit 126 -> 127 bump](https://github.com/NixOS/nixpkgs/pull/473068). Maybe @skissue can take a look?
