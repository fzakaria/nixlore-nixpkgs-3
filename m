From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor NVidia drivers
Date: Tue, 31 Jan 2017 20:10:49 +0000
Message-ID: <22304.c276477652@nixpkgs.nixlore.dev>
In-Reply-To: <22304@nixpkgs.nixlore.dev>
References: <22304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22304#issuecomment-276477652
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can link anyway to glvnd-provided libGL shim during build-time and then just put another libGL on `$LD_LIBRARY_PATH` instead, if the driver requires it.
