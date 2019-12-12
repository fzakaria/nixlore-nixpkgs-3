From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: Use wrapQtAppsHook
Date: Thu, 12 Dec 2019 03:57:11 +0000
Message-ID: <75405.c564839203@nixpkgs.nixlore.dev>
In-Reply-To: <75405@nixpkgs.nixlore.dev>
References: <75405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75405#issuecomment-564839203
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that because #71089 has not been merged yet, the Qt `mkDerivation` is still needed at this time to get the correct flags. If you know that I’m wrong, feel free to override me.
