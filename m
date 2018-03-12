From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLinux: add overrides for modules
Date: Mon, 12 Mar 2018 19:47:25 +0000
Message-ID: <34672.c372439708@nixpkgs.nixlore.dev>
In-Reply-To: <34672@nixpkgs.nixlore.dev>
References: <34672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34672#issuecomment-372439708
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably "only" rebuilds kernels (and modules), so that seems OK for master (and the count is typically close to 500 in such cases).
