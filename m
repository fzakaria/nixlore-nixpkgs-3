From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Go: 1.11.5 -> 1.11.6 and 1.12 -> 1.12.1
Date: Thu, 21 Mar 2019 20:17:25 +0000
Message-ID: <57711.c475386162@nixpkgs.nixlore.dev>
In-Reply-To: <57711@nixpkgs.nixlore.dev>
References: <57711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57711#issuecomment-475386162
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cacert was added to build inputs on staging which adds SSL_CERT_FILE automatically making 06cda50c7b60e0dce3a7a32de43026f7df3c4536 and the other variables unnecessary.
