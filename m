From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FreeRADIUS improvements
Date: Mon, 09 Jan 2023 07:51:43 +0000
Message-ID: <82252.c1375219836@nixpkgs.nixlore.dev>
In-Reply-To: <82252@nixpkgs.nixlore.dev>
References: <82252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82252#issuecomment-1375219836
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of test certificates breaks [Getting started tutorial](https://wiki.freeradius.org/guide/Getting-Started), which is not great for begginers (like me :slightly_smiling_face:). I think it would be better to add cert generation as additional output to passthrough.
