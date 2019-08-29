From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Thu, 29 Aug 2019 05:47:15 +0000
Message-ID: <67598.c526033662@nixpkgs.nixlore.dev>
In-Reply-To: <67598@nixpkgs.nixlore.dev>
References: <67598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598#issuecomment-526033662
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to provide a new setting I believe, and I agree the default should be changed. I am a bit hesitant as to how to change it though. I would say let's keep the current behavior and wait a bit before changing it, maybe mention it in 19.09 release notes ?
