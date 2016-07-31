From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: init at 5.5.2
Date: Sun, 31 Jul 2016 20:05:57 +0000
Message-ID: <9499.c236453439@nixpkgs.nixlore.dev>
In-Reply-To: <9499@nixpkgs.nixlore.dev>
References: <9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9499#issuecomment-236453439
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I understand the pain of figuring out build rules for nix and therefore going the binary-route I'm a bit worried about the proliferation of pre-compiled downloads in nixpkgs, especially for Java (as is the case here).

What do you think about adding an additional field to meta to mark binary-download packages? Then we could keep some stats?
