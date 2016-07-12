From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix systemd dependency
Date: Tue, 12 Jul 2016 23:11:19 +0000
Message-ID: <16879.c232209369@nixpkgs.nixlore.dev>
In-Reply-To: <16879@nixpkgs.nixlore.dev>
References: <16879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16879#issuecomment-232209369
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bjornfor, the problem occurs not with USB redirection, but rather when attempting to add a 'USB Host Device' or 'PCI Host Device', virt-manager fails to list any devices and reports "Connection does not support host device enumeration".

I'll update the commit message later today.
