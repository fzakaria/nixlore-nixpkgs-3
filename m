From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Remove jack2 by default
Date: Sun, 23 Jun 2019 10:15:44 +0000
Message-ID: <63677.c504738038@nixpkgs.nixlore.dev>
In-Reply-To: <63677@nixpkgs.nixlore.dev>
References: <63677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63677#issuecomment-504738038
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fine with me too. Actually zbar in gst-pluglins-bad is very similar, and also pulls in big qt dependencies (that are currently broken), see https://hydra.nixos.org/build/95265067
That broken qtbase can be reached via ffado or zbar, while those packages build fine separately for some reason.
