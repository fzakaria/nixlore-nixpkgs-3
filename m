From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable texture floats by default
Date: Tue, 21 Mar 2017 13:27:45 +0000
Message-ID: <24162.c288077526@nixpkgs.nixlore.dev>
In-Reply-To: <24162@nixpkgs.nixlore.dev>
References: <24162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24162#issuecomment-288077526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, *if* we want to open path for the future option, better set this to `true` only in `mesa_drivers`.
