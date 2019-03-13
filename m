From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libu2f-host: 1.1.7 -> 1.1.9
Date: Wed, 13 Mar 2019 23:06:05 +0000
Message-ID: <57521.c472640637@nixpkgs.nixlore.dev>
In-Reply-To: <57521@nixpkgs.nixlore.dev>
References: <57521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57521#issuecomment-472640637
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure on darwin and no build attempt on x86_64-linux. Let's try again.
@GrahamcOfBorg  build libu2f-host pam_u2f yubikey-manager
