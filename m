From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postresql: fix preStart script
Date: Sat, 29 Mar 2014 12:51:51 +0000
Message-ID: <2058.c38994732@nixpkgs.nixlore.dev>
In-Reply-To: <2058@nixpkgs.nixlore.dev>
References: <2058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2058#issuecomment-38994732
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well preStart script fails without this, at least for me. We sure should write a test for postgresql.
