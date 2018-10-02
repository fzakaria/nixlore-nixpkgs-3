From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.29.0 -> 1.29.1
Date: Tue, 02 Oct 2018 10:55:47 +0000
Message-ID: <47649.c426231660@nixpkgs.nixlore.dev>
In-Reply-To: <47649@nixpkgs.nixlore.dev>
References: <47649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47649#issuecomment-426231660
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When backporting to 18.03 don't forget to also disable the checkPhase there as well.
