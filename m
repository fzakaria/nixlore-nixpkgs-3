From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Wed, 15 Mar 2017 17:06:41 +0000
Message-ID: <23122.c286811155@nixpkgs.nixlore.dev>
In-Reply-To: <23122@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#issuecomment-286811155
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus I figured it out, and I'll push a fix soon. See https://github.com/golang/go/commit/91563ced5897faf729a34be7081568efcfedda31 for details 😄 

luckily for us, the patch actually applies to older versions of Go as well, so the change to nixpkgs is pretty easy.
