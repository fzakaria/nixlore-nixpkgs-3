From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox.service failing with 'ConditionVirtualization=oracle not met'
Date: Mon, 30 Apr 2018 10:40:33 +0000
Message-ID: <39710.c385363698@nixpkgs.nixlore.dev>
In-Reply-To: <39710@nixpkgs.nixlore.dev>
References: <39710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39710#issuecomment-385363698
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears I was mistaken about the purpose of this setting, and it's only meant to be used inside VMs and not on the host like I was doing. Sorry for the hassle!
