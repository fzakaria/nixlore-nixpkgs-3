From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 21 Mar 2018 21:03:38 +0000
Message-ID: <36893.c375094848@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-375094848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix GDM. I tested all GNOME applications and they seem to be working (except for Orca since liblouis dependency does not build).

Calling for testers so we can merge this ASAP.
