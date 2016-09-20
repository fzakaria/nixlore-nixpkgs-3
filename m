From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Spock-api-ghcjs_doesn=E2=80=99t_find_ghcjs-base?=
Date: Tue, 20 Sep 2016 14:09:35 +0000
Message-ID: <18789.c248312306@nixpkgs.nixlore.dev>
In-Reply-To: <18789@nixpkgs.nixlore.dev>
References: <18789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18789#issuecomment-248312306
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `ghcjs` was missing because of an other failed experiment of mine. When you remove the null, it builds.

The question is: where and why is it added?
