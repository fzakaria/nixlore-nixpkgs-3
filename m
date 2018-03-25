From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome2.zenity: Add docbook_xml_dtd_412 to prevent build failure
Date: Sun, 25 Mar 2018 17:26:22 +0000
Message-ID: <37005.c375987645@nixpkgs.nixlore.dev>
In-Reply-To: <37005@nixpkgs.nixlore.dev>
References: <37005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37005#issuecomment-375987645
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect this to be a snadboxing issue, but Hydra runs with sandboxing.

We had a recent example of nondeterminism during patching that makes it random which files are fresher. In this case it shouldn't be an issue, but maybe there is some corner case about tarballs.
