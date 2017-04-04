From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: fix build on darwin
Date: Tue, 04 Apr 2017 23:52:49 +0000
Message-ID: <24559.c291677095@nixpkgs.nixlore.dev>
In-Reply-To: <24559@nixpkgs.nixlore.dev>
References: <24559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24559#issuecomment-291677095
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In future, I'd guard this on `stdenv.cc.isClang` rather than `isDarwin`, since I think that's the actual issue, right?
