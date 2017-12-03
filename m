From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sun, 03 Dec 2017 02:25:04 +0000
Message-ID: <24986.c348735336@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-348735336
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why but settings only get saved if ```pkgs.gnome3.dconf``` is explicitly installed on the system. Even when I add the package to ```buildInputs```, the settings aren't saved. What would be the reason behind this and the solution?
