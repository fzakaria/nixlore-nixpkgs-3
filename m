From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Sun, 21 Aug 2016 22:55:35 +0000
Message-ID: <17886.c241287566@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-241287566
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi there are over 300 files that use `cmakeFlags`, I want to get some feedback before updating the remaining files (which should be fairly mechanical). This is by nature a big PR and I'd like to ensure this is a wanted change before sinking that much time into it.
