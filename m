From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.35.1 -> 1.36.0
Date: Fri, 22 Feb 2019 08:07:48 +0000
Message-ID: <56181.r206695993@nixpkgs.nixlore.dev>
In-Reply-To: <56181@nixpkgs.nixlore.dev>
References: <56181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56181#pullrequestreview-206695993
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The few _direct_ dependencies and change-list seem OK.  I just hope darwin stdenv won't break, but that doesn't seem likely and we can simply revert if it happens.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
