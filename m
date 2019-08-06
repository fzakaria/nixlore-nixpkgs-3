From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: 3.4.14 -> 4.0.5
Date: Tue, 06 Aug 2019 20:39:42 +0000
Message-ID: <66224.c518834941@nixpkgs.nixlore.dev>
In-Reply-To: <66224@nixpkgs.nixlore.dev>
References: <66224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66224#issuecomment-518834941
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Looks like the patch around watchdog is indeed no longer needed so I removed it (I must have old version of nixpkgs) I also applied your suggestion to treat option as an absolute path if it starts with a slash.
