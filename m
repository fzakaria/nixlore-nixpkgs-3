From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Sat, 13 May 2017 14:46:58 +0000
Message-ID: <20576.c301252787@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301252787
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've now tried to run kmail from @ttuegel's branch with stable nixos 17.03. That fails with this error:

The problem of missing platform plugins is something that I fixed in master, but I had to rollback slightly to get Akonadi working, so I need to fine-tune this more.
