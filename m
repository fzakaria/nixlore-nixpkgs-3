From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: add banner item
Date: Tue, 01 Oct 2019 05:05:16 +0000
Message-ID: <68887.c536866250@nixpkgs.nixlore.dev>
In-Reply-To: <68887@nixpkgs.nixlore.dev>
References: <68887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68887#issuecomment-536866250
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using "none" as a default was not to my taste in the end (also it prevented having a banner with the content "none") so I made null the default as you initally suggested. My next concern is that Banner expecting a path, maybe it would be best to just accept a path instead of lines ? (though I think in 90% cases, lines is more convenient).
