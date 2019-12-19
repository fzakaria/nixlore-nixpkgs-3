From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: "Sign in with google" causes browser to open, without any link
Date: Thu, 19 Dec 2019 15:56:57 +0000
Message-ID: <75903.c567548856@nixpkgs.nixlore.dev>
In-Reply-To: <75903@nixpkgs.nixlore.dev>
References: <75903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75903#issuecomment-567548856
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, I've started on fixing this. I found also that our current .desktop file refers to incorrect mime schema (`zoomtg` but should `zoommtg`). This is necessary to make web URL to launch zoom app.

EDIT: no, mime schema is fine, it is just me dumb reading...
