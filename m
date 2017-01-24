From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install ssh permitroot
Date: Tue, 24 Jan 2017 10:49:30 +0000
Message-ID: <22076.c274770095@nixpkgs.nixlore.dev>
In-Reply-To: <22076@nixpkgs.nixlore.dev>
References: <22076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22076#issuecomment-274770095
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The danger here is that if we ever add a user account with a default password to the the installation media (e.g. `demo` / `demo` as in the VirtualBox image), then this leaves the user vulnerable as soon as they start `sshd`.
