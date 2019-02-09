From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Sat, 09 Feb 2019 21:12:05 +0000
Message-ID: <54525.c462079811@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-462079811
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason we don't make `wrapQtAppsHook` part of the KDE specific `mkDerivation` and apply it unconditionally to avoid having to touch everything in `kdeApplications`?

@peterhoeg I haven't tried that, but it should be OK.

EDIT: For that matter, I don't see any reason not add `wrapQtAppsHook` to `qt5.mkDerivation`.
