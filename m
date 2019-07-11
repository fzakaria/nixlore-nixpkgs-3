From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: Before network-online.target
Date: Thu, 11 Jul 2019 11:50:14 +0000
Message-ID: <64621.c510453320@nixpkgs.nixlore.dev>
In-Reply-To: <64621@nixpkgs.nixlore.dev>
References: <64621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64621#issuecomment-510453320
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we make `cloud-init` depending on `network-online.target` as well? https://github.com/NixOS/nixpkgs/commit/48f7778d996fae8ab5e7177ac39ce9e86ed37b9b
