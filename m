From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix paths returned by qmake -query
Date: Fri, 26 Jul 2019 15:19:52 +0000
Message-ID: <57097.c515494764@nixpkgs.nixlore.dev>
In-Reply-To: <57097@nixpkgs.nixlore.dev>
References: <57097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57097#issuecomment-515494764
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @samueldr Thanks for tracking this down! I think we should revert while we figure it out. Any objections?
