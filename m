From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Correct `wrapProgram` invocations
Date: Fri, 15 Sep 2017 12:28:11 +0000
Message-ID: <29419.c329768361@nixpkgs.nixlore.dev>
In-Reply-To: <29419@nixpkgs.nixlore.dev>
References: <29419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29419#issuecomment-329768361
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/commit/2cd342cfb361cfa6413e6612028997079c2fa9ed#commitcomment-22034819 this commit originally caused some problems for firefox, which were later fixed. I expect we need to backport those fixes as well?
