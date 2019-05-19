From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Sun, 19 May 2019 07:42:43 +0000
Message-ID: <61366.r239224828@nixpkgs.nixlore.dev>
In-Reply-To: <61366@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#pullrequestreview-239224828
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Emptying the trash results in
```
(dde-file-manager:18488): GLib-GIO-ERROR **: 00:55:03.494: Settings schema 'com.deepin.dde.sound-effect' is not installed
```

So I'm guessing some code brings in a transitive dependency on that settings schema.
