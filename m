From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sat, 01 Jun 2019 23:38:39 +0000
Message-ID: <61978.c497985819@nixpkgs.nixlore.dev>
In-Reply-To: <61978@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#issuecomment-497985819
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the same behaviour. Input methods fundamentally work. Preferences for ibus-table via ibus-setup interface do not show. Preferences do, however, work by clicking the tray icon and choosing “Setup”.
