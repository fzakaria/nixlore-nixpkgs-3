From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zswap: loading modules to late
Date: Fri, 23 Oct 2020 12:29:06 +0000
Message-ID: <44901.c715311506@nixpkgs.nixlore.dev>
In-Reply-To: <44901@nixpkgs.nixlore.dev>
References: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901#issuecomment-715311506
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think they had these modules built in. setting this up in userspace after loading the os is the sane way of doing it for now. we should join the `systemd-swap` bandwagon.
