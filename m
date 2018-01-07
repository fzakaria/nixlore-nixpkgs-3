From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: add hook that sets SSL_CERT_FILE
Date: Sun, 07 Jan 2018 12:33:15 +0000
Message-ID: <33010.c355819836@nixpkgs.nixlore.dev>
In-Reply-To: <33010@nixpkgs.nixlore.dev>
References: <33010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33010#issuecomment-355819836
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 FYI apparently `envHooks` don't exist any more - https://github.com/NixOS/nixpkgs/issues/33458#issuecomment-355724805 -- so this may need to be adjusted accordingly.
