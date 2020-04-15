From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg fails to use yubikey
Date: Wed, 15 Apr 2020 19:35:36 +0000
Message-ID: <85127.c614239299@nixpkgs.nixlore.dev>
In-Reply-To: <85127@nixpkgs.nixlore.dev>
References: <85127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85127#issuecomment-614239299
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke my setup as well. I don't use pcscd. With pcscd I could get gnupg working again (but in an annoying way because it has never worked well and is also pointless as it doesn't provide any value). The suggested fix by @srhb is working for me.
