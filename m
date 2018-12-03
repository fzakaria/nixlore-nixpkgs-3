From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 3.0.5 crashes out with GLib-GIO-ERROR when launching open file dialog.
Date: Mon, 03 Dec 2018 21:03:00 +0000
Message-ID: <50985.c443869090@nixpkgs.nixlore.dev>
In-Reply-To: <50985@nixpkgs.nixlore.dev>
References: <50985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50985#issuecomment-443869090
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar That doesn't appear to be enough, I even tried adding it to `buildInputs` (replacing `makeWrapper`) and it still breaks.
