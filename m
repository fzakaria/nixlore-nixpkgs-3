From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 7.1 -> 7.3 and move to Qt5
Date: Tue, 02 Jan 2018 16:35:37 +0000
Message-ID: <30539.c354808818@nixpkgs.nixlore.dev>
In-Reply-To: <30539@nixpkgs.nixlore.dev>
References: <30539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30539#issuecomment-354808818
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I don't know how deep you dug some months ago so I might just repeating things.

According to this thread (https://productforums.google.com/forum/#!topic/maps/IHTPNCzW4EA;context-place=topicsearchin/maps/category$3Alinux%7Csort:relevance%7Cspell:false) Google Earth 7.3 doesn't support several graphic drivers anymore.

We stay at 7.1 (https://drive.google.com/file/d/0Bx0YZ3Xi3rgTcTNjelJwUEVkNDQ/view), however I'm not sure if this is the best solution since we'll have to find a better approach sooner or later (and I'm unfortunately no expert when it comes to graphic drivers :D)
