From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptsetup open --type=tcrypt no longer works (regression)
Date: Mon, 30 Nov 2020 15:17:24 +0000
Message-ID: <54019.c735848974@nixpkgs.nixlore.dev>
In-Reply-To: <54019@nixpkgs.nixlore.dev>
References: <54019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54019#issuecomment-735848974
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer are you sure this is still an issue? This seems to have been solved by #62838.

e.g. cryptsetup benchmark works just fine on my machine.
