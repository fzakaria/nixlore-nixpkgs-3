From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option defaults referring to store paths should display in manual
Date: Fri, 25 Sep 2015 18:25:33 +0000
Message-ID: <10039.c143314630@nixpkgs.nixlore.dev>
In-Reply-To: <10039@nixpkgs.nixlore.dev>
References: <10039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10039#issuecomment-143314630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp: I meant to strip the dependencies at _evaluation_ time, i.e. the same derivation would be generated if only the hashes have changed, I believe.
