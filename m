From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkd: allow to supply own unit files
Date: Fri, 18 Nov 2016 11:42:38 +0000
Message-ID: <20482.c261513074@nixpkgs.nixlore.dev>
In-Reply-To: <20482@nixpkgs.nixlore.dev>
References: <20482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20482#issuecomment-261513074
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would work in theory, but i fear that this module is currently not maintained. 
It should at least have a field where keys can be passed, which are not type checked.
