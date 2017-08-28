From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client 2.3.2
Date: Mon, 28 Aug 2017 20:44:09 +0000
Message-ID: <28645.c325475725@nixpkgs.nixlore.dev>
In-Reply-To: <28645@nixpkgs.nixlore.dev>
References: <28645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28645#issuecomment-325475725
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Mic92!

By the way, are you aware of a direct way to obtain the sha256 hash for the git repository in connection with `fetchSubmodules = true`? In my case I first put an arbitrary hash, tried to build (which obviously failed) and then copied the hash from the failure message. However, that felt a bit like a dirty hack…
