From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Mon, 23 Jul 2018 08:32:05 +0000
Message-ID: <43844.c406981383@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-406981383
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching around the internet showed that `infinity` was incompatible with older versions of systemd. Looks like this should be already fixed/implemented in the version that is currently used, but as I have no other ideas, I'm changing this timeout to 1day. Can someone please kick-off the tests again?
