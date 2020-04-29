From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup-generator no longer working
Date: Wed, 29 Apr 2020 12:33:16 +0000
Message-ID: <75540.c621173300@nixpkgs.nixlore.dev>
In-Reply-To: <75540@nixpkgs.nixlore.dev>
References: <75540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75540#issuecomment-621173300
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the highlight! I already had some patches cooking to finally fix cryptsetup generators by default - see https://github.com/NixOS/nixpkgs/pull/66856. I'll try to get back to this this week. 

This basically removes the custom cryptsetup-enabled systemd package and removes the cyclic dependency.
