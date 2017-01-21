From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Sat, 21 Jan 2017 09:14:46 +0000
Message-ID: <20656.c274250069@nixpkgs.nixlore.dev>
In-Reply-To: <20656@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#issuecomment-274250069
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker 1.13 has been released few days ago. I just started locally patching the derivation and found this when I was halfway.

@vdemeester Will you be updatingthis to use `buildGoPackage` instead of `mkDerivation`?
@offlinehacker Any further comments or is this LGTM?
