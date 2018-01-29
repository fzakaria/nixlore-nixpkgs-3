From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus use incorrect file associations
Date: Mon, 29 Jan 2018 02:32:00 +0000
Message-ID: <34349.c361123871@nixpkgs.nixlore.dev>
In-Reply-To: <34349@nixpkgs.nixlore.dev>
References: <34349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34349#issuecomment-361123871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a duplicate of https://github.com/NixOS/nixpkgs/issues/12280. I think adding `shared_mime_info` to `XDG_DATA_DIRS` like we do for Evince (https://github.com/NixOS/nixpkgs/pull/14217) would be the most proper solution.
