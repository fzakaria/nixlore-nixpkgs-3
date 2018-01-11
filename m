From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: 2017-09-29T19-16-56Z -> 2018-01-02T23-07-00Z
Date: Thu, 11 Jan 2018 18:40:28 +0000
Message-ID: <33724.c357021573@nixpkgs.nixlore.dev>
In-Reply-To: <33724@nixpkgs.nixlore.dev>
References: <33724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33724#issuecomment-357021573
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 adding `++ stdenv.lib.optionals stdenv.isDarwin [ CoreFoundation ];` is the proper fix here?
