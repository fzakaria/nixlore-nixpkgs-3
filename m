From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: allow overriding driver compilation
Date: Fri, 03 Mar 2017 16:11:42 +0000
Message-ID: <23451.c283995848@nixpkgs.nixlore.dev>
In-Reply-To: <23451@nixpkgs.nixlore.dev>
References: <23451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23451#issuecomment-283995848
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mass rebuilds?  If you care for drivers, it should be enough to only override `mesa_drivers` and nothing depends on that.
