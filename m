From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: init at 1.0.8
Date: Mon, 04 Mar 2019 01:49:28 +0000
Message-ID: <56748.c469091478@nixpkgs.nixlore.dev>
In-Reply-To: <56748@nixpkgs.nixlore.dev>
References: <56748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56748#issuecomment-469091478
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli - I think this may be some of the issues mentioned in #43150 - I switched to `wrapGAppsHook` and explicitly specified the `hicolor-icon-theme` `buildInput`. Try now?
