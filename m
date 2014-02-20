From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade Systemd to v209
Date: Thu, 20 Feb 2014 20:13:32 +0000
Message-ID: <1795.c35663777@nixpkgs.nixlore.dev>
In-Reply-To: <1795@nixpkgs.nixlore.dev>
References: <1795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1795#issuecomment-35663777
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think that the networkd component would be a great improvement over our current handling of bridges, vlans, and bonds. It sounds like it should be something handled upstream and the hotplugging support looks to be better.

@vcunat I completely agree considering this is a huge change for the systemd project, and it looks like we don't have more than 7 days before 14.02 goes out. I just wanted to propose this change as the systemd package has been stagnating even though the project seems to be moving right along.
