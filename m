From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Sun, 03 Feb 2019 05:08:19 +0000
Message-ID: <54525.c460023722@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-460023722
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason we don't make ```wrapQtAppsHook``` part of the KDE specific ```mkDerivation``` and apply it unconditionally to avoid having to touch everything in ```kdeApplications```?
