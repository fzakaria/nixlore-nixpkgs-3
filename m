From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: disable flakey TestGcSys test
Date: Wed, 16 Oct 2019 09:13:49 +0000
Message-ID: <70368.c542607566@nixpkgs.nixlore.dev>
In-Reply-To: <70368@nixpkgs.nixlore.dev>
References: <70368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70368#issuecomment-542607566
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: I'm not sure if reverting yours is necessary, as it might actually address some useful cases (the GO team has their reasons, after all), but I'm really not familiar with go internals to judge that.
