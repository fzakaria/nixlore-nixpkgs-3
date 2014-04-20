From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added a fixed time using libfaketime to stdenv.
Date: Sun, 20 Apr 2014 10:14:30 +0000
Message-ID: <2196.c40891908@nixpkgs.nixlore.dev>
In-Reply-To: <2196@nixpkgs.nixlore.dev>
References: <2196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2196#issuecomment-40891908
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti  No, using libfaketime breaks some builds, so overriding **DATE** and **TIME** is required.
