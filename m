From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: disable flakey TestGcSys test
Date: Wed, 09 Oct 2019 18:29:15 +0000
Message-ID: <70368.c540129438@nixpkgs.nixlore.dev>
In-Reply-To: <70368@nixpkgs.nixlore.dev>
References: <70368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70368#issuecomment-540129438
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Alright, that's great news! Thanks! A pity it didn't seem to work back then on ofBorg. Im going to close the PR then. But I'm still wondering what is possibly different in the ofBorg environment. Maybe someone could trigger the fixing commit on ofBorg to see if this still fails while succeeding on hydra?
