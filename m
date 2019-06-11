From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: move docs to correct location
Date: Tue, 11 Jun 2019 11:07:13 +0000
Message-ID: <62442.c500794319@nixpkgs.nixlore.dev>
In-Reply-To: <62442@nixpkgs.nixlore.dev>
References: <62442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62442#issuecomment-500794319
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, OK, it was amdgpu for me as well.  Intel skylake + X seems fine as it is.  Perhaps we should use a wrapper to set this variable?  Do you know about any down-sides?  (I haven't read that forum thread properly, at least not yet.)
