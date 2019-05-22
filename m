From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua*Packages TLS updates
Date: Wed, 22 May 2019 07:34:55 +0000
Message-ID: <61818.c494688696@nixpkgs.nixlore.dev>
In-Reply-To: <61818@nixpkgs.nixlore.dev>
References: <61818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61818#issuecomment-494688696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated expression didn't contain openssl reference (not surprising), so I added it to `buildInputs` via the usual overrides, but they still couldn't find headers from the package.  I was probably doing something wrong; in any case I chose a quicker solution for now.
