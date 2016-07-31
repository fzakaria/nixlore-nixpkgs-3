From: "adolfogc" <adolfogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qt57: add darwin support + add new modules
Date: Sun, 31 Jul 2016 15:41:15 +0000
Message-ID: <17328.c236436922@nixpkgs.nixlore.dev>
In-Reply-To: <17328@nixpkgs.nixlore.dev>
References: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328#issuecomment-236436922
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I've rebased and included the darwin changes (please note there are other changes as well). I omitted the QtStylePlugins library because I saw you added support for building the GTK theme in [#17369](NixOS/nixpkgs#17369) and I don't see a reason to add those plugins anymore.
