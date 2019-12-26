From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: init at release-20191223T204324
Date: Thu, 26 Dec 2019 01:30:28 +0000
Message-ID: <75124.c568945117@nixpkgs.nixlore.dev>
In-Reply-To: <75124@nixpkgs.nixlore.dev>
References: <75124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75124#issuecomment-568945117
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, currently `clojure-lsp` is self-contained Java program, and relies in the Java runtime present in the user environment, maybe later we could add a wrapper with `jre`
