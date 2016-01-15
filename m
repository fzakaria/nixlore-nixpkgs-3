From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] budgie-desktop: init at 10.2.2
Date: Fri, 15 Jan 2016 13:04:57 +0000
Message-ID: <12150.c171954683@nixpkgs.nixlore.dev>
In-Reply-To: <12150@nixpkgs.nixlore.dev>
References: <12150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12150#issuecomment-171954683
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchFromGitHub` needs no proper tarballs; it's meant for fetching (and unpacking) dynamically generated archives.
