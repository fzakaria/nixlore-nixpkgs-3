From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.8 -> 2.10
Date: Sun, 12 May 2019 02:19:27 +0000
Message-ID: <58869.c491558639@nixpkgs.nixlore.dev>
In-Reply-To: <58869@nixpkgs.nixlore.dev>
References: <58869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58869#issuecomment-491558639
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej this package is currently broken (at runtime) in production. Are you able to address the issues here?

It appears the `No module named 'journal'` error is expected, though the `Namespace Gtk not available` is not. See https://github.com/jendrikseipp/rednotebook/issues/326.
