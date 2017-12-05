From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2-cutter: init at 1.0(.0), radare2 qt gui
Date: Tue, 05 Dec 2017 14:27:28 +0000
Message-ID: <32345.c349319665@nixpkgs.nixlore.dev>
In-Reply-To: <32345@nixpkgs.nixlore.dev>
References: <32345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32345#issuecomment-349319665
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to using qmake instead of cmake since a)documentation says it's the "official" way and b)no custom install phase needed
