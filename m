From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee never disables discrete graphics card
Date: Tue, 01 Nov 2016 06:32:35 +0000
Message-ID: <20047.c257498530@nixpkgs.nixlore.dev>
In-Reply-To: <20047@nixpkgs.nixlore.dev>
References: <20047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20047#issuecomment-257498530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue (example https://github.com/Bumblebee-Project/Bumblebee/issues/699), so backporting solution from upstream fixes the issue: https://github.com/NixOS/nixpkgs/pull/20003
