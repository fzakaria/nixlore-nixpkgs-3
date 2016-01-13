From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 10:39:54 +0000
Message-ID: <12132.c171250592@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171250592
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've nailed it. For me https://github.com/abbradar/nixpkgs/commit/c6356b9fe51d2d2acbc7492467fafa1981791f20 fixed it -- @heydojo, can you please check if this patch is needed for you too?
