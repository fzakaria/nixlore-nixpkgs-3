From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 2.6.4 crashes
Date: Sat, 11 Apr 2020 22:00:29 +0000
Message-ID: <84311.c612522095@nixpkgs.nixlore.dev>
In-Reply-To: <84311@nixpkgs.nixlore.dev>
References: <84311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84311#issuecomment-612522095
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GLib-GIO-ERROR **: 22:45:30.751: Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'

(sigh) This is a common issue. A fix like this should work: https://github.com/NixOS/nixpkgs/pull/84449
