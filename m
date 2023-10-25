From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Wed, 25 Oct 2023 18:17:56 +0000
Message-ID: <72220.c1779811987@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-1779811987
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `gradle` (from nixpkgs) doesn't pick up `$GRADLE_OPTS` but `gradlew` (that comes with your average react native project) does. 

Hopefully this will clean up some confusion.
