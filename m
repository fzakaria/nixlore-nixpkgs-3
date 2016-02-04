From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: set-source-date-epoch-to-latest.sh uses non-portable 'stat -c'
Date: Thu, 04 Feb 2016 05:30:06 +0000
Message-ID: <12809.c179648661@nixpkgs.nixlore.dev>
In-Reply-To: <12809@nixpkgs.nixlore.dev>
References: <12809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12809#issuecomment-179648661
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial version landed in 81e530a7499e3f06bec13b6ec974d0f1e3a4ab84 and contained a check for darwin. In 38460cfe7246f34ccb09768b1435b9dcfd739e3b the check was removed, but I don't think the actual implementation was adjusted to actually support darwin?
