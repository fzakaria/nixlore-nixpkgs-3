From: "Mistuke" <Mistuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 15 Jul 2018 11:44:53 +0000
Message-ID: <41340.c405085586@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405085586
X-GitHub-Login: Mistuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 as far as I know it's something that has no other effects but allowing the response files. I think it's because at implementation time only ld supported this. So it's safe to turn on always as long as you either only use ld or all linkers you use support response files.
