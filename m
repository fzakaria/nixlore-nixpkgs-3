From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.webkitgtk: 2.20.1 -> 2.20.2
Date: Fri, 11 May 2018 10:08:36 +0000
Message-ID: <40315.c388321531@nixpkgs.nixlore.dev>
In-Reply-To: <40315@nixpkgs.nixlore.dev>
References: <40315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40315#issuecomment-388321531
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains a CVE fix: https://webkitgtk.org/2018/05/07/webkitgtk2.20.2-released.html, so maybe this should go directly to master after all (and backported to 18.03 if there are no problems).

cc @bendlas
