From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.nautilus does not recognize image mimetypes
Date: Thu, 15 Feb 2018 00:34:40 +0000
Message-ID: <12280.c365791272@nixpkgs.nixlore.dev>
In-Reply-To: <12280@nixpkgs.nixlore.dev>
References: <12280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12280#issuecomment-365791272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding `shared_mime_info` to `XDG_DATA_DIRS` like we do for Evince (https://github.com/NixOS/nixpkgs/pull/14217) would be the most proper solution.
