From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics state is broken after resume from suspend-to-RAM
Date: Sat, 07 Mar 2015 17:39:54 +0000
Message-ID: <6692.c77700196@nixpkgs.nixlore.dev>
In-Reply-To: <6692@nixpkgs.nixlore.dev>
References: <6692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6692#issuecomment-77700196
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks the workaround from that thread (run glxgears before suspending) works for me, and the fix is already upstream in the 4.0 kernel, so I'll close this for now. Thanks!
