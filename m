From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] kde_applications: 18.12.03 -> 19.04.1; kdeFrameworks: 5.56 -> 5.58; plasma-5: 5.15.3 -> 5.15.5
Date: Mon, 22 Apr 2019 21:06:23 +0000
Message-ID: <60035.c485552757@nixpkgs.nixlore.dev>
In-Reply-To: <60035@nixpkgs.nixlore.dev>
References: <60035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60035#issuecomment-485552757
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kdenlive is trying to download https://github.com/rttrorg/rttr during build

That's what it does when it can't find it 
* https://github.com/KDE/kdenlive/blob/1d833e731a66b815adb5639d9a25c38368595ed6/CMakeLists.txt#L129

I don't think it's packaged so we'll need to add it.
