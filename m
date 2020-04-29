From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson does not detect boost correctly
Date: Wed, 29 Apr 2020 16:27:39 +0000
Message-ID: <55409.c621321208@nixpkgs.nixlore.dev>
In-Reply-To: <55409@nixpkgs.nixlore.dev>
References: <55409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55409#issuecomment-621321208
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djahandarie that is a [different issue](https://github.com/NixOS/nixpkgs/issues/86131) and was fixed in https://github.com/NixOS/nixpkgs/commit/61a2045c9a2fd10ce061341209a5b3a649b6cc01.

This one is Darwin specific and unrelated to the Meson's recent rewrite of the `boost` module. Would be nice to check if it fixed this issue.
