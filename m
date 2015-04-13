From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Mon, 13 Apr 2015 09:21:43 +0000
Message-ID: <7357.c92288377@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-92288377
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the stable NM branches do NOT contain those fixes. I just checked yesterday and [asked upstream](https://bugzilla.gnome.org/show_bug.cgi?id=731014#c72). I judged by presence of  `data/85-nm-unmanaged.rules`, which was added in one of the fixing commits.
