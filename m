From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Tue, 06 Jan 2015 17:03:37 +0000
Message-ID: <5515.c68894698@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515#issuecomment-68894698
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed @wmertens comments.
I also moved rm -f /root/key.pub /root/authorized-keys-metadata in order to clean up even if wget fails.
