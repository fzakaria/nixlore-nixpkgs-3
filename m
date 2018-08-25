From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sat, 25 Aug 2018 21:14:00 +0000
Message-ID: <39329.c415996969@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-415996969
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made the change conditional on `stateVersion` and added documentation. First tests look ok, but needs more testing.
