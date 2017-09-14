From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 14 Sep 2017 14:43:43 +0000
Message-ID: <29366.c329504600@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-329504600
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @globin 
this is open source code, everyone can do with it what he wants. i'm only saying that we take care of this code which is usually done by the `meta` attribute and is best practice also. 

this abstraction makes mainly sense in nixpkgs as with the tests we can check if it is working after changes, thus less breakages when developers change things. this is the whole point of hydra and makes bug tracking much easier.

currently `nixcloud.email` won't even show up in the nixos options serach as it is not in the `services` search field.
