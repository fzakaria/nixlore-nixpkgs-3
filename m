From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jid: init at 0.6.1
Date: Wed, 14 Dec 2016 09:21:28 +0000
Message-ID: <20923.c266984071@nixpkgs.nixlore.dev>
In-Reply-To: <20923@nixpkgs.nixlore.dev>
References: <20923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20923#issuecomment-266984071
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, yes. It seems **very** strange for `buildGoPackage` to do that, as it's significantly larger set even than `go.meta.platforms`.
