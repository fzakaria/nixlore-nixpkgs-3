From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop : unsupported key ring, the database cannot be opened
Date: Mon, 14 Dec 2026 04:14:26 +0000
Message-ID: <415765.c7687356256@nixpkgs.nixlore.dev>
In-Reply-To: <415765@nixpkgs.nixlore.dev>
References: <415765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415765#issuecomment-7687356256
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, seems you only need to do it `once`. Then on next invocation, electron will magically select the correct password store
