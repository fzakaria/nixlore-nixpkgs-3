From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eagle package broken
Date: Tue, 22 Oct 2019 20:01:34 +0000
Message-ID: <71649.c545128961@nixpkgs.nixlore.dev>
In-Reply-To: <71649@nixpkgs.nixlore.dev>
References: <71649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71649#issuecomment-545128961
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, the eagle expression should use mkDerivation from qt instead of stdenv. And perhaps look into using autoPatchelfHook.
