From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Thu, 29 Oct 2020 21:42:10 +0000
Message-ID: <85955.c719041112@nixpkgs.nixlore.dev>
In-Reply-To: <85955@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#issuecomment-719041112
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still crashes with 
```
(mate-tweak:29513): GLib-GIO-ERROR **: 17:41:44.100: Settings schema 'org.mate.session.required-components' is not installed
```

in a pure environment. Can we add mate-session to buildInputs?
