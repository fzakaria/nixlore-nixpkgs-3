From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix polybarFull
Date: Wed, 24 Jul 2019 11:26:27 +0000
Message-ID: <64441.c514593175@nixpkgs.nixlore.dev>
In-Reply-To: <64441@nixpkgs.nixlore.dev>
References: <64441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64441#issuecomment-514593175
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some in the derivation already, but they do not fail the build.

They fail evaluation locally. They probably do not fail on Hydra because that would break evaluation for every package, IIUC.
