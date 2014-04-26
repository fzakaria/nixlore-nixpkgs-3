From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybinder-3.0: Add package
Date: Sat, 26 Apr 2014 22:47:37 +0000
Message-ID: <2417.c41483280@nixpkgs.nixlore.dev>
In-Reply-To: <2417@nixpkgs.nixlore.dev>
References: <2417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2417#issuecomment-41483280
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is the version that compiles against gtk3 whereas the keybinder package we already have in nixpkgs is for gtk2 (according to https://github.com/engla/keybinder)?

Our current keybinder package has both gtk2 and gtk3 buildInputs... hm....
