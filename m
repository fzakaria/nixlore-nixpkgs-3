From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: muse-sounds-manager: aborts upon selecting custom muse sounds installation location
Date: Mon, 21 Dec 2026 11:47:52 +0000
Message-ID: <490591.c7911006661@nixpkgs.nixlore.dev>
In-Reply-To: <490591@nixpkgs.nixlore.dev>
References: <490591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490591#issuecomment-7911006661
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

Since 5 months ago, the issue has been masked by Muse Sounds Manager itself by not opening the folder picker at all.

Now Muse Sounds Manager v2.3.3 seems to solve the problem and the error appears again.

According to the [changelog](https://support.musehub.com/en/articles/15070607-changelog#h_191c35b1c4)

> Fixed issue where a custom download location could not be selected, as the folder picker never opened

I'll continue to debug this and coordinate with Muse team in finding the root cause of the failure.
