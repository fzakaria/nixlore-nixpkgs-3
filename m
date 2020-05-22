From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 cannot be (cross-)built
Date: Fri, 22 May 2020 06:57:36 +0000
Message-ID: <88554.c632525032@nixpkgs.nixlore.dev>
In-Reply-To: <88554@nixpkgs.nixlore.dev>
References: <88554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88554#issuecomment-632525032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `-Wno-error=missing-attributes` should downgrade this one to a warning.  (But I haven't even checked if this is enough to make it all build.)
