From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass, gpg: decryption failed: No secret key
Date: Sat, 18 Jan 2020 21:25:08 +0000
Message-ID: <75551.c575939757@nixpkgs.nixlore.dev>
In-Reply-To: <75551@nixpkgs.nixlore.dev>
References: <75551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75551#issuecomment-575939757
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now broken on `nixos-unstable` too. If it is an intentional backwards incompatibility which will require users to update their configs, we should make sure we document it in the release notes for 20.03.
