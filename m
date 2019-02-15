From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.dconf: fix build on Darwin
Date: Fri, 15 Feb 2019 21:33:36 +0000
Message-ID: <55800.c464208889@nixpkgs.nixlore.dev>
In-Reply-To: <55800@nixpkgs.nixlore.dev>
References: <55800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55800#issuecomment-464208889
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer do we officially support BSD systems? This affects them too AFAIK from the linked issue. Otherwise, I'll gate it to Darwin and switch the base back to master.
