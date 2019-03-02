From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gdm: 3.30.2 -> 3.30.3
Date: Sat, 02 Mar 2019 11:24:25 +0000
Message-ID: <56668.c468911822@nixpkgs.nixlore.dev>
In-Reply-To: <56668@nixpkgs.nixlore.dev>
References: <56668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56668#issuecomment-468911822
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[changelog](https://gitlab.gnome.org/GNOME/gdm/blob/1397118b6a7c2a32ff34a7efa1c7a345485cdc5d/NEWS):

- Screen lock bypass fix (when timed login is enabled) (CVE-2019-3825)
- Translation updates

Should be backported to 19.03.
