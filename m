From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-characters: correct entry point
Date: Tue, 20 Aug 2019 18:47:28 +0000
Message-ID: <67110.c523146532@nixpkgs.nixlore.dev>
In-Reply-To: <67110@nixpkgs.nixlore.dev>
References: <67110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67110#issuecomment-523146532
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a general issue with wrapping scripts that use `argv[0]`, as linux does not allow to overwrite it when execing scripts, see https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-362466527.
