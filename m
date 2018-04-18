From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: Semi-frequent freezing on 4.15
Date: Wed, 18 Apr 2018 04:19:55 +0000
Message-ID: <37909.c382254765@nixpkgs.nixlore.dev>
In-Reply-To: <37909@nixpkgs.nixlore.dev>
References: <37909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37909#issuecomment-382254765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bcachefs and AMDGPU appear to share kernel memory, in which AMDGPU already has a problem running out of currently
Closing because this isn't a nixpkgs problem.
