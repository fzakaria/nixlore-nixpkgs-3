From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lost git over ssh access to GitLab after update
Date: Thu, 05 Dec 2019 15:11:48 +0000
Message-ID: <74978.c562171707@nixpkgs.nixlore.dev>
In-Reply-To: <74978@nixpkgs.nixlore.dev>
References: <74978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74978#issuecomment-562171707
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try removing/commenting out the broken key and re-adding it from the interface, we had this broken state for a few keys too and that fixed it. It also is fixed on current nixpkgs branches
