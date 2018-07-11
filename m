From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Wed, 11 Jul 2018 14:59:32 +0000
Message-ID: <42864.r136281592@nixpkgs.nixlore.dev>
In-Reply-To: <42864@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864#pullrequestreview-136281592
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a makeWrapper call adding QT_PLUGIN_PATH around ```$out/bin/wireshark``` makes more sense here.
