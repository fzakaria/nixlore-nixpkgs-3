From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostinato: fix build
Date: Thu, 09 Mar 2017 16:59:37 +0000
Message-ID: <23667.c285412237@nixpkgs.nixlore.dev>
In-Reply-To: <23667@nixpkgs.nixlore.dev>
References: <23667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23667#issuecomment-285412237
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next up:

````
output path ‘/nix/store/ia85wb28286hj4p2ra7bvz4164hhrdl3-disable-remote.diff’ has sha256 hash ‘0dvjax9c0spvq8cdjnkbnm65wlzaml259yragf95kzg611vszfmj’ when ‘1jby2yi1miyr3b5l63w014vccmliir0l15hba0nc9fzvs71xnryx’ was expected
````

Probably you put the hash of `fetchurl` to the expression that uses `fetchpatch`.
