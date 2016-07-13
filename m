From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Wed, 13 Jul 2016 14:24:03 +0000
Message-ID: <16911.c232370979@nixpkgs.nixlore.dev>
In-Reply-To: <16911@nixpkgs.nixlore.dev>
References: <16911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16911#issuecomment-232370979
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can already start a shutdown by sending an ACPI shutdown event. At least, that works in VirtualBox.
