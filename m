From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_39: fix on darwin
Date: Wed, 19 Oct 2016 12:03:49 +0000
Message-ID: <19674.c254792736@nixpkgs.nixlore.dev>
In-Reply-To: <19674@nixpkgs.nixlore.dev>
References: <19674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19674#issuecomment-254792736
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Curious if you know why it needs libxpc. Just thinking forward to if we wanted to use this for a stdenv bootstrap since using unfree stuff like `libxpc` in the stdenv makes things a lot messier.
