From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce virtualisation.libvirtd.qemuOvmf.
Date: Mon, 08 May 2017 09:51:59 +0000
Message-ID: <25397.c299823603@nixpkgs.nixlore.dev>
In-Reply-To: <25397@nixpkgs.nixlore.dev>
References: <25397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25397#issuecomment-299823603
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They do

So will this not fail if we are referring to the files in the RO store? Don't we need to copy them out to /var instead?
