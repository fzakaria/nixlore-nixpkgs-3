From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 14 Sep 2017 15:17:07 +0000
Message-ID: <29366.c329515176@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-329515176
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler @Mic92 @globin 
is the problem here the `nixcloud.email` namespace or the actual implementation? we also have `services.gitlab` which basically is a rather complex service as it combines many different services in nixpkgs already and is closely related to gitlab. i think that the gitlab service in nixpkgs is a wonderful thing as it makes use of the service easy, teaches how to unse bundler and to combine different nixos modules into a new abstraction.

i think the same is true for this abstraction. maybe we can rename the abstraction into `services.nixcloudemail` or similar. not sure about the name but we should not name it `services.email` as it makes it very unclear what such a service covers and what not.
