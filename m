From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Fri, 24 Aug 2018 06:27:15 +0000
Message-ID: <45432.c415664163@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-415664163
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra probably wouldn't be affected significantly, except the extra bandwidth possibly (I actually don't know the CDN pricing, etc.).  From my point of view it was mainly about users whose system updates may be (e.g.) several hundred megabytes larger than before.  And optimization OCD, kind of.
