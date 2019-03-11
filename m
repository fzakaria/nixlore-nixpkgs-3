From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.3.0 -> 2.3.1
Date: Mon, 11 Mar 2019 00:47:47 +0000
Message-ID: <57212.c471371684@nixpkgs.nixlore.dev>
In-Reply-To: <57212@nixpkgs.nixlore.dev>
References: <57212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57212#issuecomment-471371684
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify the issue in that release was
> Some distributions offer older Audacity 2.3.0 which is broken on Linux, or 2.0.6, 2.1.0 or 2.1.1 that were incorrectly built against too recent wxWidgets (3.0.x). In that case, obtain a package for Audacity 2.1.2 or later (this might require updating to a later version of your distribution), or build the older version of Audacity against wxWidgets 2.8.12. Audacity 2.3.1 may be built against wxWidgets 3.0.2 or 3.1.1.
