From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: remove 2.6 and 3.3
Date: Sat, 24 Sep 2016 09:05:43 +0000
Message-ID: <18917.c249354314@nixpkgs.nixlore.dev>
In-Reply-To: <18917@nixpkgs.nixlore.dev>
References: <18917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18917#issuecomment-249354314
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas `python26` is currently marked as broken. The package set isn't evaluated, so if you keep the one you might as well keep the other as well.
