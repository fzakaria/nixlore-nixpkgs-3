From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Do not overwrite existing config files
Date: Sun, 13 Dec 2015 21:56:59 +0000
Message-ID: <11658.c164301714@nixpkgs.nixlore.dev>
In-Reply-To: <11658@nixpkgs.nixlore.dev>
References: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658#issuecomment-164301714
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb: Doesn't this PR eventually cause users to miss out on upstream config changes? Ideally there should be some kind of merge here, right? (I'm not familiar with all the stuff that goes into /etc/ for libvirtd.)
