From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: Increase startup timeout
Date: Wed, 07 Sep 2016 07:53:09 +0000
Message-ID: <18377.c245203565@nixpkgs.nixlore.dev>
In-Reply-To: <18377@nixpkgs.nixlore.dev>
References: <18377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18377#issuecomment-245203565
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I have the feeling that this fix works for nixos-containers but might fail for lxc containers when the behaviour is different there. But maybe we tackle that problem when the test for lxc+nixos fails ;-)
