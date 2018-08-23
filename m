From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix pre start script
Date: Thu, 23 Aug 2018 09:38:10 +0000
Message-ID: <44979.c415355215@nixpkgs.nixlore.dev>
In-Reply-To: <44979@nixpkgs.nixlore.dev>
References: <44979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44979#issuecomment-415355215
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature fixes exactly this error.Am 23.08.2018 10:00 schrieb Nikita Uvarov <notifications@github.com>:I'm not sure if it's relevant to this PR, but I'm running gitea on nixos 18.03 and currently, it's failing to start with this error message:
panic: fail to set message file(uk-UA): open conf/locale/locale_uk-UA.ini: no such file or directory

—You are receiving this because you authored the thread.Reply to this email directly, view it on GitHub, or mute the thread.
