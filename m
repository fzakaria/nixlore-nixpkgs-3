From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add installed tests
Date: Sun, 20 Oct 2019 14:13:58 +0000
Message-ID: <34987.c544256179@nixpkgs.nixlore.dev>
In-Reply-To: <34987@nixpkgs.nixlore.dev>
References: <34987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34987#issuecomment-544256179
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ibus apparently has something based on gdtr https://github.com/fujiwarat/ibus-anthy/commit/5a9e4858f1a2b6cad02ef1d272fc5bed959ec0bf, we should probably use that to prevent things like https://github.com/NixOS/nixpkgs/issues/68837 from reoccurring.
