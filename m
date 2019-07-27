From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgdata: add gnome-online-accounts to propagatedBuildInputs
Date: Sat, 27 Jul 2019 01:15:37 +0000
Message-ID: <65442.c515639865@nixpkgs.nixlore.dev>
In-Reply-To: <65442@nixpkgs.nixlore.dev>
References: <65442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65442#issuecomment-515639865
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh that was an intentional change 
* https://gitlab.gnome.org/GNOME/libgdata/merge_requests/6/diffs?commit_id=0d463dcda944dedce3050f4d541fbfeccba9b569

We should add `gnome-online-accounts` to `propagatedBuildInputs` in `libgdata`.
