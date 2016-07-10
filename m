From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE Plasma 5.7 and KDE Frameworks 5.24
Date: Sun, 10 Jul 2016 22:07:44 +0000
Message-ID: <16838.c231613769@nixpkgs.nixlore.dev>
In-Reply-To: <16838@nixpkgs.nixlore.dev>
References: <16838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16838#issuecomment-231613769
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel The digital clock widget is just text, so font is a prime suspect. However, a different font makes no difference. Also I've removed the entire panel and replaced it with a default panel. 
When the panel is on the left or right side of the screen, the characters scale well with the width of the panel.
