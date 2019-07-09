From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa Darwin support
Date: Tue, 09 Jul 2019 12:04:18 +0000
Message-ID: <63912.c509614760@nixpkgs.nixlore.dev>
In-Reply-To: <63912@nixpkgs.nixlore.dev>
References: <63912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63912#issuecomment-509614760
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current staging-next iteration https://github.com/NixOS/nixpkgs/pull/64236 we have thousands of darwin failures due to mesa not building (even though only headers would be used anyway IIRC).  This can be re-based with a trivial conflict, but I don't have time to give it a proper review now.
