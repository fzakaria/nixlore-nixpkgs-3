From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt macdeploytool complains about not finding qmlimportscanner
Date: Mon, 24 Jun 2019 11:53:00 +0000
Message-ID: <63093.c504977221@nixpkgs.nixlore.dev>
In-Reply-To: <63093@nixpkgs.nixlore.dev>
References: <63093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63093#issuecomment-504977221
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I was actually using the old one by mistake...  I am getting new errors though:
```
WARNING: QML file parse error (deployment will continue):
WARNING: "qmlimportscanner: No such file or directory: \"/nix/store/iig4cmj9141scr7bb0b32ns4rlcl16kz-qtbase-5.12.0/lib/qt-5.12/qml\"\n"
ERROR: qmlimportscanner output error. Expected json array, got:
ERROR: ""
```
I will investigate...
