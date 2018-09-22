From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jabref: 3.8.1 -> 4.3.1
Date: Sat, 22 Sep 2018 00:21:08 +0000
Message-ID: <47113.c423702080@nixpkgs.nixlore.dev>
In-Reply-To: <47113@nixpkgs.nixlore.dev>
References: <47113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47113#issuecomment-423702080
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main downside of this change is that we now use the unfree oraclejdk.  Ideally we could package [openjfx](https://wiki.openjdk.java.net/display/OpenJFX/Building+OpenJFX) instead, and keep using openjdk.
