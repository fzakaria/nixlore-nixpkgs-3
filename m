From: "liggitt" <liggitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.17.3 -> 1.18.0
Date: Mon, 06 Apr 2020 19:14:46 +0000
Message-ID: <83984.c609984732@nixpkgs.nixlore.dev>
In-Reply-To: <83984@nixpkgs.nixlore.dev>
References: <83984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83984#issuecomment-609984732
X-GitHub-Login: liggitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that those APIs defaulted off in 1.16, and 1.18 makes that default behavior permanent. Unless you were explicitly overriding the defaults to re-enable in 1.16/1.17, this won't affect you.
