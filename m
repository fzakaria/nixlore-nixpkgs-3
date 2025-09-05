From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdr: fix overrideAttrs
Date: Fri, 05 Sep 2025 19:29:37 +0000
Message-ID: <59083.c3259504927@nixpkgs.nixlore.dev>
In-Reply-To: <59083@nixpkgs.nixlore.dev>
References: <59083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59083#issuecomment-3259504927
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d you have typo here (https://github.com/NixOS/nixpkgs/pull/59083/files#diff-5594dab3db63deb54fb020a0d1e61c18cdc58109405e51936e52be33383ae312R18-R20), this `inherit` will do nothing
