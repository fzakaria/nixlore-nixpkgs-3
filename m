From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add missing licenses
Date: Wed, 23 Dec 2026 18:03:58 +0000
Message-ID: <43716.c8003275058@nixpkgs.nixlore.dev>
In-Reply-To: <43716@nixpkgs.nixlore.dev>
References: <43716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43716#issuecomment-8003275058
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223180358.Wac5TVN-9SJ4c6T8TX1_oNO6kDqCaftyfiFqjkfeyKQ@z>

From what @wolfgangwalther said in https://github.com/NixOS/nixpkgs/pull/562151/changes#issuecomment-5630297593

I feel we should:
- Use nixpkgs' license only in packages that are joining others, but don't take stuff from outside nixpkgs.
- Use `lib.licenses.AND` of all packages, (perhaps?) including nixpkgs' license, for mixes which include at least one patch only available in nixpkgs.
