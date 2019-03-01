From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qtwebview to 5.11 and 5.12 packages
Date: Fri, 01 Mar 2019 22:42:41 +0000
Message-ID: <56577.c468836698@nixpkgs.nixlore.dev>
In-Reply-To: <56577@nixpkgs.nixlore.dev>
References: <56577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56577#issuecomment-468836698
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it will need qtwebengine to actually display something:

https://github.com/qt/qtwebview/blob/5.12/src/plugins/plugins.pro#L11
