From: "talon" <talon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.2.3-1 -> 1.2.6-1
Date: Mon, 20 Jul 2020 21:25:26 +0000
Message-ID: <84430.c661341589@nixpkgs.nixlore.dev>
In-Reply-To: <84430@nixpkgs.nixlore.dev>
References: <84430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84430#issuecomment-661341589
X-GitHub-Login: talon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones I believe this is closed because 1) there's a newer version out but more importantly 2) [ever since 1.2.4 the bridge depends on Qt 5.13](https://github.com/ProtonMail/proton-bridge/blob/master/Changelog.md#v124-brooklyn-beta-2019-12-16) which means we have to wait for https://github.com/NixOS/nixpkgs/pull/84232 to be merged before protonmail-bridge can be updated to the latest version again
