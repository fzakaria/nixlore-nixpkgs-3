From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Tue, 23 Feb 2021 09:25:49 +0000
Message-ID: <77383.c784031610@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-784031610
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a simplified test without nextcloud. Sadly `loolforkit` now dumps core - https://gist.github.com/sorki/48997cb80f85b9f4bfde8dbc0e39e6fb which seems to be caused by the rebase. I've pushed a prior-rebase backup to https://github.com/otevrenamesta/nixpkgs/tree/lool-b to be able to bisect.
