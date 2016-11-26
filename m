From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZIP does not support timestamps before 1980
Date: Sat, 26 Nov 2016 09:54:41 +0000
Message-ID: <20716.c263054646@nixpkgs.nixlore.dev>
In-Reply-To: <20716@nixpkgs.nixlore.dev>
References: <20716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20716#issuecomment-263054646
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also `ensureNewerSourcesHook`, which has the advantage of producing always the same timestamps (but for shell envs you probably don't care).
