From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winePackages.fonts: init at 4.0
Date: Thu, 13 Jun 2019 16:34:20 +0000
Message-ID: <63044.c501779211@nixpkgs.nixlore.dev>
In-Reply-To: <63044@nixpkgs.nixlore.dev>
References: <63044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63044#issuecomment-501779211
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think so, except for Wine.
We use `.ttf` in Linux. For each `.ttf` there is one `.sfd`, which are a FontForge plaintext database files. From those the "DOS compatible Bitmap fonts" (`.fon`) are generated.
https://wiki.winehq.org/Packaging#Fonts
