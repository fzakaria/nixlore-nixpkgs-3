From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] WIP: flexget: 2.10.40 -> 2.10.82
Date: Sat, 02 Sep 2017 07:50:16 +0000
Message-ID: <28615.c326728997@nixpkgs.nixlore.dev>
In-Reply-To: <28615@nixpkgs.nixlore.dev>
References: <28615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28615#issuecomment-326728997
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for also looking at this. A minor improvement would be to use `checkInputs` for the test dependencies so that if the tests are disabled, they won't actually be added to the build.
