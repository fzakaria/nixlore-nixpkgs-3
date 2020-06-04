From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: 3.5 -> 3.8.9.3
Date: Thu, 04 Jun 2020 09:01:14 +0000
Message-ID: <88889.c638717784@nixpkgs.nixlore.dev>
In-Reply-To: <88889@nixpkgs.nixlore.dev>
References: <88889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88889#issuecomment-638717784
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work.
For backporting this to 20.03 there is a section about it in the manual:
https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches
basically create a cherry-pick -x PR against release-20.03
