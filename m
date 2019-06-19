From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: remove --no-remote option
Date: Wed, 19 Jun 2019 17:12:45 +0000
Message-ID: <63527.c503649619@nixpkgs.nixlore.dev>
In-Reply-To: <63527@nixpkgs.nixlore.dev>
References: <63527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63527#issuecomment-503649619
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked it down all the way to https://github.com/NixOS/nixpkgs/commit/19ecb7f287c8a85775a099aec1ce5866fefd38b9#diff-f761f1b234f85824da764291f88c1097R196 which was the initial commit. @joachifm do you remember the reason behind the `--no-remote` flag?
