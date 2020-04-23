From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.17.3 -> 1.18.0
Date: Thu, 23 Apr 2020 14:42:29 +0000
Message-ID: <85869.c618435373@nixpkgs.nixlore.dev>
In-Reply-To: <85869@nixpkgs.nixlore.dev>
References: <85869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85869#issuecomment-618435373
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert Also I can see that `cri-o` switch to using go modules, so we should be able to use `buildGoModule` in this derivation, shouldn't we ? :angel:
