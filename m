From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: gnome-keyring-3.28.2: 1 advisory
Date: Thu, 12 Mar 2020 05:28:20 +0000
Message-ID: <55387.c598013587@nixpkgs.nixlore.dev>
In-Reply-To: <55387@nixpkgs.nixlore.dev>
References: <55387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55387#issuecomment-598013587
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conclusion on https://gitlab.gnome.org/GNOME/gnome-keyring/issues/5 that this is not going to get fixed, because "any process running as user X can read the unlocked keyring" is working as intended. I think we should close this (is there a way to mark CVEs as "ignored" so it doesn't fire again?)
