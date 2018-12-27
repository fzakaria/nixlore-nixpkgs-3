From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: denemo "GLib-GIO - ERROR : No GSettings schemas are installed on the system"
Date: Thu, 27 Dec 2018 19:32:17 +0000
Message-ID: <52958.c450215850@nixpkgs.nixlore.dev>
In-Reply-To: <52958@nixpkgs.nixlore.dev>
References: <52958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52958#issuecomment-450215850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be `wrapGAppsHook` in the `nativeBuildInputs`, see https://github.com/NixOS/nixpkgs/pull/43150
