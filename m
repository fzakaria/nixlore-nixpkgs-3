From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 04:10:17 +0000
Message-ID: <57859.c474191159@nixpkgs.nixlore.dev>
In-Reply-To: <57859@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#issuecomment-474191159
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They provide an icon at `hicolor` so I think we should put `hicolor-icon-theme` in `buildInputs`.
Even if we don't need the setup hook, I think it's a good idea for it to be there.
