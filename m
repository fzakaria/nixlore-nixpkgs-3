From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] geogebra: init at 5.0.264.0
Date: Tue, 02 Aug 2016 06:59:24 +0000
Message-ID: <17400.c236818079@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400#issuecomment-236818079
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be GPL3, CC BY-NC-SA 3.0 and GeoGebra, with the last one being unfree. You can add this last license to `lib.licenses`, and then add all three to `meta.licenses`.
