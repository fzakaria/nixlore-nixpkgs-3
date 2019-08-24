From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow changing xdg-user-dirs with environment.etc
Date: Sat, 24 Aug 2019 16:56:21 +0000
Message-ID: <67389.c524565570@nixpkgs.nixlore.dev>
In-Reply-To: <67389@nixpkgs.nixlore.dev>
References: <67389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67389#issuecomment-524565570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the updated config, everything is as it should be:

![Screenshot from 2019-08-24 18-54-57](https://user-images.githubusercontent.com/705123/63640442-b4173e80-c6a0-11e9-9939-fb20549777be.png)

It is weird that the wrong `defaults` file still created the directories, though.
