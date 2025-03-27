From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Thu, 27 Mar 2025 01:46:56 +0000
Message-ID: <67576.c2756232606@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2756232606
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar
> **Edit:** It looks like GIMP now starts much slower for me (20+ seconds compared to 3 on GIMP 2, most of the time appears to be stuck on loading gradients, need to investigate)

There is no startup performance regression for me on GIMP3 (other than the first start); if anything, it's a little bit faster than before. Maybe it's something related to your configuration?
