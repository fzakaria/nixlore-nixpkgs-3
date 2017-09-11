From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Mon, 11 Sep 2017 12:26:22 +0000
Message-ID: <29184.c328513232@nixpkgs.nixlore.dev>
In-Reply-To: <29184@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#issuecomment-328513232
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good now :-) The final thing would be to amend the "yabar: update to 2017-09-09" commit to something like "yabar: cleanup package" and remove the `version = "2017-09-09";` change (since it is now actually done in the "yabar: add `unstable` package" commit.
