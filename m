From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: disable distributed tests
Date: Sat, 10 Nov 2018 00:55:15 +0000
Message-ID: <49902.c437541456@nixpkgs.nixlore.dev>
In-Reply-To: <49902@nixpkgs.nixlore.dev>
References: <49902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49902#issuecomment-437541456
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk does not look trivial because of the openblas upgrade. You can make a pull request targeting [staging-18.09](https://github.com/NixOS/nixpkgs/tree/staging-18.09) include the changes of this pr and #46562
