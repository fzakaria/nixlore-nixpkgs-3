From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: support for native messaging hosts in wrapper
Date: Mon, 13 Nov 2017 22:56:18 +0000
Message-ID: <31572.c344087444@nixpkgs.nixlore.dev>
In-Reply-To: <31572@nixpkgs.nixlore.dev>
References: <31572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31572#issuecomment-344087444
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe I have found another way. Most of the code of native messaging is written in JavaScript and theoretically it should be possible to change it in the wrapper. I known where and what to change but I have problems with repacking `omni.ja`.
