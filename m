From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce for the kernel package in grsecurity.enable is a bit awkward
Date: Wed, 26 Apr 2017 15:39:18 +0000
Message-ID: <25246.c297451714@nixpkgs.nixlore.dev>
In-Reply-To: <25246@nixpkgs.nixlore.dev>
References: <25246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25246#issuecomment-297451714
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why didn't asserts work? I agree that it makes sense to make it hard to screw up; mostly just want to make sure this works sensibly in more scenarios. Building an image/machine that doesn't boot out of the box isn't the best user experience 😄
