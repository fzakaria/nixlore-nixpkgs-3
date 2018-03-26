From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk-2.20: build broken on hydra
Date: Mon, 26 Mar 2018 18:48:20 +0000
Message-ID: <37878.c376271784@nixpkgs.nixlore.dev>
In-Reply-To: <37878@nixpkgs.nixlore.dev>
References: <37878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37878#issuecomment-376271784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is an intermittent failure, see https://github.com/NixOS/nixpkgs/pull/36893, not much we can do about it other than restarting the build. I opened an upstream issue https://bugs.webkit.org/show_bug.cgi?id=183788
