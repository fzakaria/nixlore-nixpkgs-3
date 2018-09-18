From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25 -> 1.8.25p1 (bugfix for systems w/o ppoll)
Date: Tue, 18 Sep 2018 23:39:42 +0000
Message-ID: <46682.c422594837@nixpkgs.nixlore.dev>
In-Reply-To: <46682@nixpkgs.nixlore.dev>
References: <46682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46682#issuecomment-422594837
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master is still on 1.8.24, the update to 1.8.25 is in staging for whatever reason (not even staging-next yet). We could revert it on staging and do 1.8.24 -> 1.8.25p1 on master instead.
