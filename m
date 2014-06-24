From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Tue, 24 Jun 2014 20:26:59 +0000
Message-ID: <3053.c47026029@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-47026029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wavewave: the "test expr" section also defines binary `-a` with the meaning of `&&`. I only knew the binary one, but it's ambiguous ;-)

I never understood the border between bash-evaluated and test-evaluated conditionals. That also might be what causes the problem.
