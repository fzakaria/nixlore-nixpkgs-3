From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.18 -> 1.19.1
Date: Mon, 20 Aug 2018 16:23:26 +0000
Message-ID: <41848.c414377212@nixpkgs.nixlore.dev>
In-Reply-To: <41848@nixpkgs.nixlore.dev>
References: <41848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41848#issuecomment-414377212
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: packaged (quick-and-very-dirty) using buildFHSUserEnv and was able to run mendeley without crashing when using the bundled pdf viewer (annotations/etc).

So there's hope! Let's see if there's a good way to do this w/o user namespaces... :)
