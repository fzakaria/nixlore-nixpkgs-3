From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teamviewer: 13.1.3026 -> 14.1.3399
Date: Fri, 18 Jan 2019 09:44:59 +0000
Message-ID: <54259.c455487075@nixpkgs.nixlore.dev>
In-Reply-To: <54259@nixpkgs.nixlore.dev>
References: <54259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54259#issuecomment-455487075
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://community.teamviewer.com/t5/Linux/Update-14-1-3399-TeamViewer-14/m-p/46523#

> We updated our dependencies to Qt 5.5 and might go to 5.6 within the next year. This gives us many new options to create a good UI, and can help us to improve HighDPI suport.
On the other hand, we are aware that some of our customers are still on systems that don't sport Qt 5.5 (or 5.6). 

I'm not familiar with qt, but I'd think this might be a problem for stable, as a backport is needed.
@Mic92 Any comments?
