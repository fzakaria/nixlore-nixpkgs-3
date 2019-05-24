From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: substitute /bin/pwd with host pwd
Date: Fri, 24 May 2019 21:55:06 +0000
Message-ID: <58979.r241958001@nixpkgs.nixlore.dev>
In-Reply-To: <58979@nixpkgs.nixlore.dev>
References: <58979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58979#pullrequestreview-241958001
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@illegalprime This change appears to break evaluation on at least darwin: https://github.com/NixOS/nixpkgs/pull/58979/checks?check_run_id=135801652
