From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Customizable fsType for make-disk-image
Date: Tue, 23 Apr 2019 11:54:34 +0000
Message-ID: <58279.c485771230@nixpkgs.nixlore.dev>
In-Reply-To: <58279@nixpkgs.nixlore.dev>
References: <58279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58279#issuecomment-485771230
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh... May I have some feedback? :sweat_smile: 

The motivation is that I noticed the expression of building raw disk images is not generic over filesystem types and I would like to make this generic over implementation of filesystem.
