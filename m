From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add missing Konsole kpart to various KDE applications
Date: Tue, 02 Aug 2016 07:02:19 +0000
Message-ID: <17435.c236818674@nixpkgs.nixlore.dev>
In-Reply-To: <17435@nixpkgs.nixlore.dev>
References: <17435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17435#issuecomment-236818674
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed Yakuake (2e538a0f55e3c40b2b02ee1c750f145eeb1cd27f) and Konversation (65c109f8875e37726a96ec8cd9e8a090c921b08c) to use `kdeWrapper` as well.

I like this new method, instead of invoking the wrapper explicitly in a phase its now declarative (at least on the outside). In my opinion we need more of this in Nixpkgs.
