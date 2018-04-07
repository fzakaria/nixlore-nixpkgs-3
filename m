From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] user/group assertion to not exceed the 32/16 character limit
Date: Sat, 07 Apr 2018 01:33:04 +0000
Message-ID: <36556.c379422941@nixpkgs.nixlore.dev>
In-Reply-To: <36556@nixpkgs.nixlore.dev>
References: <36556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36556#issuecomment-379422941
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke a module I maintain that uses a 21-character group name, which worked fine previously.
