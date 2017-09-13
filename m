From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_kobodeluxe_=E2=80=93_cannot_save_player_profile_and_savegam?= =?utf-8?q?es?=
Date: Wed, 13 Sep 2017 11:38:14 +0000
Message-ID: <29111.c329140937@nixpkgs.nixlore.dev>
In-Reply-To: <29111@nixpkgs.nixlore.dev>
References: <29111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29111#issuecomment-329140937
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it will need a `wrapProgram` call in the postInstall hook, to always pass `-scores`
