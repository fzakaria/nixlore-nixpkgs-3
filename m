From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zotero cannot open file chooser dialog
Date: Mon, 30 Mar 2020 13:28:15 +0000
Message-ID: <83699.c605998822@nixpkgs.nixlore.dev>
In-Reply-To: <83699@nixpkgs.nixlore.dev>
References: <83699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83699#issuecomment-605998822
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace can confirm why this addresses the issue. Before I make a pull request, could you please elaborate on why `glib` needs to be in `buildInputs`? It seems to work either way.
