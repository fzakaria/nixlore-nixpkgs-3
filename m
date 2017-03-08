From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Wed, 08 Mar 2017 18:16:05 +0000
Message-ID: <23562.c285122129@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-285122129
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SaffronSnail: On topic. Packages added to configuration.nix in environment.systemPackages are not expected to compose into development environment. It's by design. So this is basically "wontfix" :-/
