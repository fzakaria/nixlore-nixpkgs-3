From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Thu, 28 Jan 2016 14:32:06 +0000
Message-ID: <12653.c176209530@nixpkgs.nixlore.dev>
In-Reply-To: <12653@nixpkgs.nixlore.dev>
References: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653#issuecomment-176209530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the first one is what is put into build inputs, and typically that's different from what you want in _user_ envs (e.g. headers).
