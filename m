From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: remove 2.6 and 3.3
Date: Sat, 24 Sep 2016 09:01:54 +0000
Message-ID: <18917.c249354169@nixpkgs.nixlore.dev>
In-Reply-To: <18917@nixpkgs.nixlore.dev>
References: <18917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18917#issuecomment-249354169
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about keeping python26 and only removing python26Packages. while we don't use python26 in nixpkgs i do see this being valuable for develop (and test) packages against multiple python versions.
