From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB 2: Gnome_Dark.png missing
Date: Wed, 14 Jun 2017 07:41:00 +0000
Message-ID: <26565.c308347461@nixpkgs.nixlore.dev>
In-Reply-To: <26565@nixpkgs.nixlore.dev>
References: <26565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26565#issuecomment-308347461
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens for me as well, definitely related to #26460 
 
Was running off latest master as of 24 hours ago with no warning message, then updated an hour ago and got this same warning.

EDIT: reverting commit aa8018103c seems to fix the problem for me
