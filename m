From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Thu, 12 Jul 2018 11:06:32 +0000
Message-ID: <37316.c404475997@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-404475997
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream here - with that commit, at least setting `QTWEBENGINE_DICTIONARIES_PATH` and `dictionaries-path.patch` shouldn't be needed anymore. With Qt >= 5.10, qutebrowser will automatically load dictionaries from `~/.local/share/qutebrowser`, and `dictcli.py` will store them there.
