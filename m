From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [RFC/WIP] multiple-outputs: Change the order of outputs to have binaries in the primary output
Date: Mon, 18 Apr 2016 11:19:31 +0000
Message-ID: <14766.c211335609@nixpkgs.nixlore.dev>
In-Reply-To: <14766@nixpkgs.nixlore.dev>
References: <14766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14766#issuecomment-211335609
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last one is correct, I believe. The users of `services.httpd.package` should choose the particular output, as they might need different on different places.
