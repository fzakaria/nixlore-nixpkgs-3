From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sat, 04 Apr 2020 16:24:08 +0000
Message-ID: <76420.c609053021@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-609053021
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@babariviere I don't think this applies to my issue. Android Studio v3.5.3 should work without problems with flutter stable v1.12.13+hotfix.8 (which is proven since you run exactly this version), but in my case the dart analyzer just crashes all the time.

And Android Studio v3.6.2 at least works correctly for regular usage with flutter for me (I'm using `com.android.tools.build:gradle:3.5.0` in my project though, so this is probably why the mentioned bug does not affect me).
