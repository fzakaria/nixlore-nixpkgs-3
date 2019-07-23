From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Tue, 23 Jul 2019 19:14:03 +0000
Message-ID: <64565.c514344996@nixpkgs.nixlore.dev>
In-Reply-To: <64565@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#issuecomment-514344996
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd have to disagree with https://github.com/NixOS/nixpkgs/pull/64565#discussion_r306473672.

The commit adds an install target https://github.com/LukeSmithxyz/kjv/commit/f4ad73539eb73f1890f4b791d8d38dd95900a4a4#diff-b67911656ef5d18c4ae36cb6741b7965R16
which in nixpkgs would always be preferred instead of doing something manually.
